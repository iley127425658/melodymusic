.class public final Laurabuyfix/MotionFx;
.super Ljava/lang/Object;
.source "MotionFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/MotionFx$MotionPress;
    }
.end annotation


# static fields
.field public static final DUR_FAST:I = 0x78

.field public static final DUR_LONG:I = 0x12c

.field public static final DUR_MID:I = 0xfa

.field public static final DUR_SHORT:I = 0xb4

.field public static final DUR_STAGGER:I = 0x41

.field public static final EASE_EMPHASIZED:Landroid/view/animation/Interpolator;

.field public static final EASE_STANDARD:Landroid/view/animation/Interpolator;

.field private static final PREF:Ljava/lang/String; = "aurabuyfix_motion"

.field public static final SPRING_SOFT:Landroid/view/animation/Interpolator;

.field private static sApp:Landroid/app/Application;

.field private static sInited:Z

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

.field private static final sMain:Landroid/os/Handler;

.field private static sPowerSave:Z

.field private static final sPressBound:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static sTopActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 31
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ecccccd    # 0.4f

    const/4 v2, 0x0

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/MotionFx;->EASE_STANDARD:Landroid/view/animation/Interpolator;

    .line 32
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ea3d70a    # 0.32f

    const v3, 0x3f3851ec    # 0.72f

    invoke-direct {v0, v1, v3, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/MotionFx;->EASE_EMPHASIZED:Landroid/view/animation/Interpolator;

    .line 33
    new-instance v0, Laurabuyfix/MotionFx$1;

    invoke-direct {v0}, Laurabuyfix/MotionFx$1;-><init>()V

    sput-object v0, Laurabuyfix/MotionFx;->SPRING_SOFT:Landroid/view/animation/Interpolator;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;

    .line 50
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/MotionFx;->sPressBound:Ljava/util/WeakHashMap;

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/MotionFx;->sMain:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 53
    sput-boolean v0, Laurabuyfix/MotionFx;->sInited:Z

    .line 54
    sput-boolean v0, Laurabuyfix/MotionFx;->sPowerSave:Z

    .line 55
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/MotionFx;->sTopActivity:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 24
    sput-boolean p0, Laurabuyfix/MotionFx;->sPowerSave:Z

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;)Z
    .registers 1

    .line 24
    invoke-static {p0}, Laurabuyfix/MotionFx;->isPowerSave(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 24
    sget-object v0, Laurabuyfix/MotionFx;->sTopActivity:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$202(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 24
    sput-object p0, Laurabuyfix/MotionFx;->sTopActivity:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$300()Ljava/util/List;
    .registers 1

    .line 24
    sget-object v0, Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;

    return-object v0
.end method

.method public static addListener(Ljava/lang/Runnable;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 166
    :cond_3
    sget-object v0, Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;

    monitor-enter v0

    .line 167
    :try_start_6
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_6 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public static animationsEnabled(Landroid/content/Context;)Z
    .registers 1

    .line 153
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static appContext()Landroid/content/Context;
    .registers 1

    .line 121
    :try_start_0
    sget-object v0, Laurabuyfix/MotionFx;->sApp:Landroid/app/Application;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object v0

    .line 122
    :catchall_9
    :cond_9
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 123
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return-object v0
.end method

.method public static cancelAllOn(Landroid/view/View;)V
    .registers 2

    if-eqz p0, :cond_14

    .line 240
    :try_start_2
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V
    :try_end_14
    .catchall {:try_start_2 .. :try_end_14} :catchall_14

    :catchall_14
    :cond_14
    return-void
.end method

.method public static dur(I)I
    .registers 2

    .line 147
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 148
    :cond_8
    invoke-static {}, Laurabuyfix/MotionFx;->isLite()Z

    move-result v0

    if-eqz v0, :cond_14

    const/16 v0, 0x78

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_14
    return p0
.end method

.method public static effectiveLevel()I
    .registers 2

    .line 135
    invoke-static {}, Laurabuyfix/MotionFx;->level()I

    move-result v0

    if-ltz v0, :cond_9

    const/4 v1, 0x2

    if-le v0, v1, :cond_a

    :cond_9
    const/4 v0, 0x0

    .line 137
    :cond_a
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 138
    invoke-static {v1}, Laurabuyfix/MotionFx;->isPowerSave(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_1b
    return v0
.end method

.method public static init(Landroid/app/Application;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 61
    :cond_3
    sput-object p0, Laurabuyfix/MotionFx;->sApp:Landroid/app/Application;

    .line 62
    const-string v0, "aurabuyfix_motion"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 63
    invoke-static {p0}, Laurabuyfix/MotionFx;->isPowerSave(Landroid/content/Context;)Z

    move-result v0

    sput-boolean v0, Laurabuyfix/MotionFx;->sPowerSave:Z

    .line 64
    sget-boolean v0, Laurabuyfix/MotionFx;->sInited:Z

    if-eqz v0, :cond_16

    return-void

    :cond_16
    const/4 v0, 0x1

    .line 65
    sput-boolean v0, Laurabuyfix/MotionFx;->sInited:Z

    .line 67
    :try_start_19
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.os.action.POWER_SAVE_MODE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 68
    new-instance v1, Laurabuyfix/MotionFx$2;

    invoke-direct {v1, p0}, Laurabuyfix/MotionFx$2;-><init>(Landroid/app/Application;)V

    invoke-virtual {p0, v1, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_28
    .catchall {:try_start_19 .. :try_end_28} :catchall_28

    .line 76
    :catchall_28
    :try_start_28
    new-instance v0, Laurabuyfix/MotionFx$3;

    invoke-direct {v0}, Laurabuyfix/MotionFx$3;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_30

    .line 97
    :catchall_30
    :try_start_30
    new-instance v0, Laurabuyfix/MotionFx$4;

    invoke-direct {v0}, Laurabuyfix/MotionFx$4;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_38

    .line 104
    :catchall_38
    invoke-static {}, Laurabuyfix/MotionFx;->notifyChanged()V

    return-void
.end method

.method public static isFull()Z
    .registers 1

    .line 142
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static isLite()Z
    .registers 2

    .line 143
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method public static isOff()Z
    .registers 2

    .line 144
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method private static isPowerSave(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    .line 109
    :try_start_1
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    if-eqz p0, :cond_12

    .line 110
    invoke-virtual {p0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_12

    if-eqz p0, :cond_12

    const/4 v0, 0x1

    :catchall_12
    :cond_12
    return v0
.end method

.method public static level()I
    .registers 3

    const/4 v0, 0x0

    .line 128
    :try_start_1
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 129
    const-string v2, "aurabuyfix_motion"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "level"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_13

    :catchall_13
    :cond_13
    return v0
.end method

.method public static notifyChanged()V
    .registers 2

    .line 182
    sget-object v0, Laurabuyfix/MotionFx;->sMain:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/MotionFx$5;

    invoke-direct {v1}, Laurabuyfix/MotionFx$5;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static press(Landroid/view/View;F)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 235
    :cond_3
    :try_start_3
    new-instance v0, Laurabuyfix/MotionFx$MotionPress;

    invoke-direct {v0, p1}, Laurabuyfix/MotionFx$MotionPress;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_b

    :catchall_b
    return-void
.end method

.method public static removeListener(Ljava/lang/Runnable;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 173
    :cond_3
    sget-object v0, Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;

    monitor-enter v0

    .line 174
    :try_start_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_c
    if-ltz v1, :cond_26

    .line 175
    sget-object v2, Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Runnable;

    if-eqz v3, :cond_20

    if-ne v3, p0, :cond_23

    .line 176
    :cond_20
    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_23
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 178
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

.method public static setLevel(I)V
    .registers 4

    .line 158
    :try_start_0
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 159
    const-string v1, "aurabuyfix_motion"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "level"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1a

    .line 161
    :catchall_1a
    :cond_1a
    invoke-static {}, Laurabuyfix/MotionFx;->notifyChanged()V

    return-void
.end method

.method public static topActivity()Landroid/app/Activity;
    .registers 1

    .line 117
    :try_start_0
    sget-object v0, Laurabuyfix/MotionFx;->sTopActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object v0

    :catchall_9
    const/4 v0, 0x0

    return-object v0
.end method
