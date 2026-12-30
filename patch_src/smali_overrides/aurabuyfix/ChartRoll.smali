.class public final Laurabuyfix/ChartRoll;
.super Ljava/lang/Object;
.source "ChartRoll.java"


# static fields
.field private static final sBarCountFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final sProgFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final sTextAnims:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/widget/TextView;",
            "Landroid/animation/ValueAnimator;",
            ">;"
        }
    .end annotation
.end field

.field private static final sViewAnims:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Landroid/animation/ValueAnimator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/ChartRoll;->sProgFields:Ljava/util/Map;

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/ChartRoll;->sBarCountFields:Ljava/util/Map;

    .line 28
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/ChartRoll;->sViewAnims:Ljava/util/WeakHashMap;

    .line 29
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/ChartRoll;->sTextAnims:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;F)V
    .registers 2

    .line 22
    invoke-static {p0, p1}, Laurabuyfix/ChartRoll;->setProgress(Landroid/view/View;F)V

    return-void
.end method

.method static synthetic access$100()Ljava/util/WeakHashMap;
    .registers 1

    .line 22
    sget-object v0, Laurabuyfix/ChartRoll;->sViewAnims:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method private static animateSubSongs(Landroid/widget/TextView;JJLandroid/view/animation/Interpolator;)V
    .registers 12

    if-nez p0, :cond_3

    return-void

    .line 145
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p5

    if-eqz p5, :cond_e

    .line 146
    invoke-interface {p5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_10

    :cond_e
    const-string p5, ""
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_35

    :goto_10
    move-object v1, p5

    .line 150
    sget-object p5, Laurabuyfix/ChartRoll;->sTextAnims:Ljava/util/WeakHashMap;

    monitor-enter p5

    .line 151
    :try_start_14
    invoke-virtual {p5, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_32

    if-eqz v0, :cond_1f

    .line 152
    :try_start_1c
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_1f

    .line 153
    :catchall_1f
    :cond_1f
    :try_start_1f
    monitor-exit p5
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_32

    const-wide/16 v2, 0x1e0

    .line 155
    invoke-static {p3, p4, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p3

    const-wide/16 v2, 0x1a4

    invoke-static {v2, v3, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    move-object v0, p0

    move-wide v2, p1

    invoke-static/range {v0 .. v5}, Laurabuyfix/NumberFlip;->flipSwapText(Landroid/widget/TextView;Ljava/lang/String;JJ)V

    return-void

    :catchall_32
    move-exception p0

    .line 153
    :try_start_33
    monitor-exit p5
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw p0

    :catchall_35
    return-void
.end method

.method private static animateView(Landroid/view/View;JJLandroid/view/animation/Interpolator;)V
    .registers 7

    .line 112
    invoke-static {p0}, Laurabuyfix/ChartRoll;->cancelViewAnim(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 113
    invoke-static {p0, v0}, Laurabuyfix/ChartRoll;->setProgress(Landroid/view/View;F)V

    const/4 v0, 0x2

    .line 114
    new-array v0, v0, [F

    fill-array-data v0, :array_3e

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 115
    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 116
    invoke-virtual {v0, p1, p2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 117
    invoke-virtual {v0, p5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 118
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 119
    new-instance p2, Laurabuyfix/ChartRoll$1;

    invoke-direct {p2, p1}, Laurabuyfix/ChartRoll$1;-><init>(Ljava/lang/ref/WeakReference;)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 128
    new-instance p2, Laurabuyfix/ChartRoll$2;

    invoke-direct {p2, p1}, Laurabuyfix/ChartRoll$2;-><init>(Ljava/lang/ref/WeakReference;)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 137
    sget-object p1, Laurabuyfix/ChartRoll;->sViewAnims:Ljava/util/WeakHashMap;

    monitor-enter p1

    :try_start_32
    invoke-virtual {p1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p1
    :try_end_36
    .catchall {:try_start_32 .. :try_end_36} :catchall_3a

    .line 138
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :catchall_3a
    move-exception p0

    .line 137
    :try_start_3b
    monitor-exit p1
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    throw p0

    nop

    :array_3e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static cancelViewAnim(Landroid/view/View;)V
    .registers 2

    .line 103
    sget-object v0, Laurabuyfix/ChartRoll;->sViewAnims:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 104
    :try_start_3
    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/animation/ValueAnimator;

    .line 105
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_10

    if-eqz p0, :cond_f

    .line 107
    :try_start_c
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_f

    :catchall_f
    :cond_f
    return-void

    :catchall_10
    move-exception p0

    .line 105
    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public static fractionAngle(FLjava/lang/Object;)F
    .registers 3

    const/high16 v0, 0x43b40000    # 360.0f

    mul-float/2addr p0, v0

    .line 73
    invoke-static {p1}, Laurabuyfix/ChartRoll;->progressOf(Ljava/lang/Object;)F

    move-result p1

    mul-float/2addr p0, p1

    return p0
.end method

.method private static progressOf(Ljava/lang/Object;)F
    .registers 5

    .line 33
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 35
    sget-object v1, Laurabuyfix/ChartRoll;->sProgFields:Ljava/util/Map;

    monitor-enter v1
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_25

    .line 36
    :try_start_7
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    if-nez v2, :cond_1c

    .line 38
    const-string v2, "animProgress"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 39
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 40
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    :cond_1c
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_7 .. :try_end_1d} :catchall_22

    .line 43
    :try_start_1d
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0
    :try_end_21
    .catchall {:try_start_1d .. :try_end_21} :catchall_25

    return p0

    :catchall_22
    move-exception p0

    .line 42
    :try_start_23
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    :try_start_24
    throw p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_25

    :catchall_25
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public static rollAll(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V
    .registers 10

    .line 93
    :try_start_0
    new-instance v6, Landroid/view/animation/PathInterpolator;

    const v0, 0x3e6147ae    # 0.22f

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e3851ec    # 0.18f

    const v3, 0x3f4ccccd    # 0.8f

    invoke-direct {v6, v2, v3, v0, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    if-eqz p0, :cond_1b

    const-wide/16 v1, 0x50

    const-wide/16 v3, 0x3b6

    move-object v0, p0

    move-object v5, v6

    .line 94
    invoke-static/range {v0 .. v5}, Laurabuyfix/ChartRoll;->animateView(Landroid/view/View;JJLandroid/view/animation/Interpolator;)V

    :cond_1b
    if-eqz p1, :cond_26

    const-wide/16 v1, 0xdc

    const-wide/16 v3, 0x41a

    move-object v0, p1

    move-object v5, v6

    .line 95
    invoke-static/range {v0 .. v5}, Laurabuyfix/ChartRoll;->animateView(Landroid/view/View;JJLandroid/view/animation/Interpolator;)V

    :cond_26
    if-eqz p2, :cond_31

    const-wide/16 v1, 0xdc

    const-wide/16 v3, 0x41a

    move-object v0, p2

    move-object v5, v6

    .line 96
    invoke-static/range {v0 .. v5}, Laurabuyfix/ChartRoll;->animateSubSongs(Landroid/widget/TextView;JJLandroid/view/animation/Interpolator;)V
    :try_end_31
    .catchall {:try_start_0 .. :try_end_31} :catchall_31

    :catchall_31
    :cond_31
    return-void
.end method

.method public static scaleAngle(FLjava/lang/Object;)F
    .registers 2

    .line 68
    invoke-static {p1}, Laurabuyfix/ChartRoll;->progressOf(Ljava/lang/Object;)F

    move-result p1

    mul-float/2addr p0, p1

    return p0
.end method

.method public static scaledBarText(JLjava/lang/Object;)Ljava/lang/String;
    .registers 3

    long-to-float p0, p0

    .line 78
    invoke-static {p2}, Laurabuyfix/ChartRoll;->progressOf(Ljava/lang/Object;)F

    move-result p1

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-long p0, p0

    .line 79
    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static scaledIntObj(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3

    .line 85
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_15

    .line 86
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    int-to-float p0, p0

    invoke-static {p1}, Laurabuyfix/ChartRoll;->progressOf(Ljava/lang/Object;)F

    move-result p1

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    .line 88
    :goto_16
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private static setProgress(Landroid/view/View;F)V
    .registers 5

    .line 52
    :try_start_0
    sget-object v0, Laurabuyfix/ChartRoll;->sProgFields:Ljava/util/Map;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_2f

    .line 53
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    if-nez v1, :cond_24

    .line 55
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "animProgress"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 56
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 57
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    :cond_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_2c

    .line 60
    :try_start_25
    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_2f

    goto :goto_2f

    :catchall_2c
    move-exception p0

    .line 59
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    :try_start_2e
    throw p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2f

    :catchall_2f
    :goto_2f
    return-void
.end method
