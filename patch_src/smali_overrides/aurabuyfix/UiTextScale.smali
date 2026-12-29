.class public final Laurabuyfix/UiTextScale;
.super Ljava/lang/Object;
.source "UiTextScale.java"


# static fields
.field public static final BODY:I = 0x1

.field private static final MAIN:Landroid/os/Handler;

.field public static final SMALL:I = 0x2

.field public static final TITLE:I

.field private static volatile sAppCtx:Landroid/content/Context;

.field private static final sHierarchy:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sInited:Z

.field private static sPrefsListener:Ljava/lang/Object;

.field private static volatile sScale:F

.field private static final sTextBase:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/widget/TextView;",
            "[F>;"
        }
    .end annotation
.end field

.field private static final sWatched:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/UiTextScale;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 33
    sput-boolean v0, Laurabuyfix/UiTextScale;->sInited:Z

    const/high16 v0, 0x3f800000    # 1.0f

    .line 34
    sput v0, Laurabuyfix/UiTextScale;->sScale:F

    .line 36
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Laurabuyfix/UiTextScale;->sWatched:Ljava/util/Map;

    .line 37
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Laurabuyfix/UiTextScale;->sTextBase:Ljava/util/Map;

    .line 38
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Laurabuyfix/UiTextScale;->sHierarchy:Ljava/util/Map;

    const/4 v0, 0x0

    .line 40
    sput-object v0, Laurabuyfix/UiTextScale;->sPrefsListener:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(F)F
    .locals 0

    .line 26
    sput p0, Laurabuyfix/UiTextScale;->sScale:F

    return p0
.end method

.method static synthetic access$100(Landroid/content/SharedPreferences;)F
    .locals 0

    .line 26
    invoke-static {p0}, Laurabuyfix/UiTextScale;->readScale(Landroid/content/SharedPreferences;)F

    move-result p0

    return p0
.end method

.method static synthetic access$200()V
    .locals 0

    .line 26
    invoke-static {}, Laurabuyfix/UiTextScale;->applyAllWatched()V

    return-void
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .locals 1

    .line 26
    sget-object v0, Laurabuyfix/UiTextScale;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400(Landroid/view/View;)V
    .locals 0

    .line 26
    invoke-static {p0}, Laurabuyfix/UiTextScale;->applyTree(Landroid/view/View;)V

    return-void
.end method

.method private static applyAllWatched()V
    .locals 4

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    sget-object v1, Laurabuyfix/UiTextScale;->sWatched:Ljava/util/Map;

    monitor-enter v1

    .line 181
    :try_start_0
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 182
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_0

    .line 183
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 185
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 186
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_0
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 187
    :try_start_1
    invoke-static {v1}, Laurabuyfix/UiTextScale;->applyTree(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_2
    return-void

    :catchall_1
    move-exception v0

    .line 185
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method private static applyFloor(FI)F
    .locals 1

    .line 131
    invoke-static {p1}, Laurabuyfix/UiTextScale;->floorFor(I)F

    move-result p1

    cmpg-float v0, p0, p1

    if-gez v0, :cond_0

    move p0, p1

    :cond_0
    return p0
.end method

.method private static applyTree(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 193
    :cond_0
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 194
    check-cast p0, Landroid/widget/TextView;

    invoke-static {p0}, Laurabuyfix/UiTextScale;->scaleTextView(Landroid/widget/TextView;)V

    goto :goto_1

    .line 195
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 196
    check-cast p0, Landroid/view/ViewGroup;

    .line 197
    invoke-static {p0}, Laurabuyfix/UiTextScale;->attachHierarchyListener(Landroid/view/ViewGroup;)V

    .line 198
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 200
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/UiTextScale;->applyTree(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private static attachHierarchyListener(Landroid/view/ViewGroup;)V
    .locals 2

    .line 234
    sget-object v0, Laurabuyfix/UiTextScale;->sHierarchy:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 235
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    :try_start_0
    new-instance v0, Laurabuyfix/UiTextScale$3;

    invoke-direct {v0}, Laurabuyfix/UiTextScale$3;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static density(Landroid/content/Context;)F
    .locals 0

    if-eqz p0, :cond_0

    .line 155
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 157
    :catchall_0
    :cond_0
    :try_start_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return p0

    :catchall_1
    const/high16 p0, 0x40300000    # 2.75f

    return p0
.end method

.method private static ensureInit(Landroid/content/Context;)V
    .locals 5

    .line 45
    sget-boolean v0, Laurabuyfix/UiTextScale;->sInited:Z

    if-eqz v0, :cond_1

    .line 46
    sget-object v0, Laurabuyfix/UiTextScale;->sAppCtx:Landroid/content/Context;

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    .line 47
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Laurabuyfix/UiTextScale;->sAppCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void

    .line 51
    :cond_1
    const-class v0, Laurabuyfix/UiTextScale;

    monitor-enter v0

    .line 52
    :try_start_1
    sget-boolean v1, Laurabuyfix/UiTextScale;->sInited:Z

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    const/4 v1, 0x0

    if-eqz p0, :cond_3

    .line 53
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    goto :goto_0

    :cond_3
    move-object p0, v1

    :goto_0
    const/4 v2, 0x1

    if-nez p0, :cond_4

    .line 56
    :try_start_2
    const-string v3, "android.app.ActivityThread"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 57
    const-string v4, "currentApplication"

    invoke-virtual {v3, v4, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 58
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 59
    invoke-virtual {v3, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 60
    instance-of v3, v1, Landroid/content/Context;

    if-eqz v3, :cond_4

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_4
    if-nez p0, :cond_5

    .line 63
    :try_start_3
    monitor-exit v0

    return-void

    .line 64
    :cond_5
    sput-object p0, Laurabuyfix/UiTextScale;->sAppCtx:Landroid/content/Context;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 66
    :try_start_4
    const-string v1, "aura.settings"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 67
    invoke-static {p0}, Laurabuyfix/UiTextScale;->readScale(Landroid/content/SharedPreferences;)F

    move-result v1

    sput v1, Laurabuyfix/UiTextScale;->sScale:F

    .line 69
    new-instance v1, Laurabuyfix/UiTextScale$1;

    invoke-direct {v1, p0}, Laurabuyfix/UiTextScale$1;-><init>(Landroid/content/SharedPreferences;)V

    .line 81
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 82
    sput-object v1, Laurabuyfix/UiTextScale;->sPrefsListener:Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 84
    :catchall_2
    :try_start_5
    sput-boolean v2, Laurabuyfix/UiTextScale;->sInited:Z

    .line 85
    monitor-exit v0

    return-void

    :catchall_3
    move-exception p0

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p0
.end method

.method private static floorFor(I)F
    .locals 1

    if-nez p0, :cond_0

    const/high16 p0, 0x41200000    # 10.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const/high16 p0, 0x41300000    # 11.0f

    goto :goto_0

    :cond_1
    const/high16 p0, 0x41100000    # 9.0f

    :goto_0
    return p0
.end method

.method public static px(Landroid/content/Context;FI)F
    .locals 2

    .line 137
    invoke-static {p0}, Laurabuyfix/UiTextScale;->density(Landroid/content/Context;)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    div-float/2addr p1, v0

    .line 139
    :cond_0
    invoke-static {p0}, Laurabuyfix/UiTextScale;->scale(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p1, p0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr p0, v1

    .line 141
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v1, 0x3a83126f    # 0.001f

    cmpl-float p0, p0, v1

    if-lez p0, :cond_1

    invoke-static {p1, p2}, Laurabuyfix/UiTextScale;->applyFloor(FI)F

    move-result p1

    :cond_1
    mul-float/2addr p1, v0

    return p1
.end method

.method private static readScale(Landroid/content/SharedPreferences;)F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    .line 91
    :try_start_0
    const-string v1, "uiScalePreset"

    const-string v2, "PERCENT_100"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 93
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 94
    const-string v2, "CUSTOM"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 95
    const-string v1, "customUiScalePercentHundredths"

    const/16 v2, 0x2710

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    const v1, 0x461c4000    # 10000.0f

    :goto_0
    div-float/2addr p0, v1

    goto :goto_1

    .line 97
    :cond_0
    const-string p0, "PERCENT_"

    invoke-virtual {v1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x8

    .line 98
    invoke-virtual {v1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 99
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    const/high16 v1, 0x42c80000    # 100.0f

    goto :goto_0

    .line 100
    :cond_1
    const-string p0, "100"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    move p0, v0

    .line 107
    :goto_1
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-nez v1, :cond_4

    const v1, 0x3ecccccd    # 0.4f

    cmpg-float v1, p0, v1

    if-ltz v1, :cond_4

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v1, p0, v1

    if-lez v1, :cond_3

    goto :goto_2

    :cond_3
    move v0, p0

    :cond_4
    :goto_2
    return v0
.end method

.method public static scale(Landroid/content/Context;)F
    .locals 0

    .line 112
    invoke-static {p0}, Laurabuyfix/UiTextScale;->ensureInit(Landroid/content/Context;)V

    .line 113
    sget p0, Laurabuyfix/UiTextScale;->sScale:F

    return p0
.end method

.method public static scaleCurrent()F
    .locals 1

    .line 117
    sget-object v0, Laurabuyfix/UiTextScale;->sAppCtx:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/UiTextScale;->scale(Landroid/content/Context;)F

    move-result v0

    return v0
.end method

.method private static scaleTextView(Landroid/widget/TextView;)V
    .locals 12

    .line 206
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 207
    invoke-static {v0}, Laurabuyfix/UiTextScale;->density(Landroid/content/Context;)F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    const/high16 v3, 0x3f800000    # 1.0f

    .line 210
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->fontScale:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmpg-float v5, v4, v2

    if-gtz v5, :cond_0

    :catchall_0
    move v4, v3

    :cond_0
    mul-float/2addr v1, v4

    .line 215
    sget-object v4, Laurabuyfix/UiTextScale;->sTextBase:Ljava/util/Map;

    invoke-interface {v4, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 216
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v6

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v5, :cond_1

    .line 217
    aget v10, v5, v9

    const/4 v11, 0x0

    cmpg-float v11, v10, v11

    if-ltz v11, :cond_1

    sub-float v10, v6, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v11, 0x3f000000    # 0.5f

    cmpl-float v10, v10, v11

    if-lez v10, :cond_3

    :cond_1
    div-float v5, v6, v1

    cmpg-float v2, v5, v2

    if-gtz v2, :cond_2

    const/high16 v5, 0x41600000    # 14.0f

    .line 220
    :cond_2
    new-array v2, v7, [F

    aput v5, v2, v8

    const/high16 v5, -0x40800000    # -1.0f

    aput v5, v2, v9

    .line 221
    invoke-interface {v4, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v5, v2

    .line 223
    :cond_3
    invoke-static {v0}, Laurabuyfix/UiTextScale;->scale(Landroid/content/Context;)F

    move-result v0

    .line 224
    aget v2, v5, v8

    mul-float/2addr v2, v0

    sub-float/2addr v0, v3

    .line 225
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v3, 0x3a83126f    # 0.001f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_4

    aget v0, v5, v8

    invoke-static {v0}, Laurabuyfix/UiTextScale;->tierFor(F)I

    move-result v0

    invoke-static {v2, v0}, Laurabuyfix/UiTextScale;->applyFloor(FI)F

    move-result v2

    :cond_4
    mul-float/2addr v1, v2

    sub-float/2addr v6, v1

    .line 227
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    .line 228
    invoke-virtual {p0, v7, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 230
    :cond_5
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p0

    aput p0, v5, v9

    return-void
.end method

.method public static sp(Landroid/content/Context;FI)F
    .locals 1

    .line 147
    invoke-static {p0}, Laurabuyfix/UiTextScale;->scale(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p1, p0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    .line 149
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v0, 0x3a83126f    # 0.001f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_0

    invoke-static {p1, p2}, Laurabuyfix/UiTextScale;->applyFloor(FI)F

    move-result p1

    :cond_0
    return p1
.end method

.method public static tierFor(F)I
    .locals 1

    const/high16 v0, 0x41800000    # 16.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/high16 v0, 0x41300000    # 11.0f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x2

    return p0
.end method

.method public static watch(Ljava/lang/Object;)V
    .locals 2

    .line 163
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 164
    :cond_0
    check-cast p0, Landroid/view/View;

    .line 165
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/UiTextScale;->ensureInit(Landroid/content/Context;)V

    .line 166
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 167
    sget-object v0, Laurabuyfix/UiTextScale;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/UiTextScale$2;

    invoke-direct {v1, p0}, Laurabuyfix/UiTextScale$2;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 173
    :cond_1
    :try_start_0
    sget-object v0, Laurabuyfix/UiTextScale;->sWatched:Ljava/util/Map;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    invoke-static {p0}, Laurabuyfix/UiTextScale;->applyTree(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
