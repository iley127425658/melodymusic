.class public final Laurabuyfix/SeamlessPlus;
.super Ljava/lang/Object;
.source "SeamlessPlus.java"


# static fields
.field private static final EXTRA_ROUTES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 38

    .line 27
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "collection"

    const-string v2, "appearance_seamless"

    const-string v3, "seamless_animation"

    const-string v4, "seamless_animation_enabled"

    const-string v5, "theme"

    const-string v6, "navigation_material"

    const-string v7, "alive_material"

    const-string v8, "login"

    const-string v9, "qq_login"

    const-string v10, "kugou_login"

    const-string v11, "floating_lyrics"

    const-string v12, "island_lyrics"

    const-string v13, "floating_lyrics_material"

    const-string v14, "cutout_ring"

    const-string v15, "rear_screen"

    const-string v16, "llm_translation"

    const-string v17, "audio_effects"

    const-string v18, "effect_library"

    const-string v19, "effect_custom"

    const-string v20, "effect_online"

    const-string v21, "blocked_songs"

    const-string v22, "downloads"

    const-string v23, "aura_sing"

    const-string v24, "aura_sing_downloads"

    const-string v25, "aura_sing_cache"

    const-string v26, "spatial_cover_downloads"

    const-string v27, "spatial_cover_cache"

    const-string v28, "home_order"

    const-string v29, "switch_user"

    const-string v30, "qq_switch_user"

    const-string v31, "performance_monitor"

    const-string v32, "diagnostics"

    const-string v33, "crash_logs"

    const-string v34, "software_update"

    const-string v35, "update_log"

    const-string v36, "donate"

    const-string v37, "about"

    filled-new-array/range {v1 .. v37}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Laurabuyfix/SeamlessPlus;->EXTRA_ROUTES:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowPushOrig(Ljava/lang/String;ZZZ)Z
    .locals 4

    .line 89
    const-string v0, "settings"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 90
    :cond_0
    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    .line 91
    :cond_1
    if-nez p2, :cond_2

    if-nez p3, :cond_2

    return v2

    .line 92
    :cond_2
    invoke-static {p0}, Laurabuyfix/SeamlessPlus;->isExpandedFeatureRoute(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 93
    :catchall_0
    move-exception v3

    .line 96
    if-eqz p1, :cond_4

    :try_start_1
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez p0, :cond_3

    if-nez p2, :cond_4

    if-nez p3, :cond_4

    :cond_3
    move v1, v2

    goto :goto_0

    .line 97
    :catchall_1
    move-exception p0

    .line 98
    return v1

    .line 96
    :cond_4
    :goto_0
    return v1
.end method

.method private static baseRoute(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 68
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 69
    :cond_0
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 70
    if-ltz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public static expandScopeOrig(Ljava/lang/String;Z)Z
    .locals 0

    .line 106
    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 107
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/SeamlessPlus;->isExpandedFeatureRoute(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 108
    :catchall_0
    move-exception p0

    .line 109
    return p1
.end method

.method private static isExpandedFeatureRoute(Ljava/lang/String;)Z
    .locals 3

    .line 74
    invoke-static {p0}, Laurabuyfix/SeamlessPlus;->baseRoute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 75
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 76
    :cond_0
    sget-object v0, Laurabuyfix/SeamlessPlus;->EXTRA_ROUTES:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 77
    :cond_1
    const-string v0, "settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    .line 78
    :cond_2
    const-string v0, "_settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "_settings:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_3

    goto :goto_0

    .line 79
    :cond_3
    const-string v0, "setting"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_4

    return v2

    .line 80
    :cond_4
    const-string v0, "appearance"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    return v2

    .line 81
    :cond_5
    const-string v0, "seamless"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    return v2

    .line 82
    :cond_6
    const-string v0, "collection"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    return v2

    .line 83
    :cond_7
    return v1

    .line 78
    :cond_8
    :goto_0
    return v2
.end method

.method public static allowPush(Ljava/lang/String;ZZZ)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Laurabuyfix/SeamlessPlus;->allowPushOrig(Ljava/lang/String;ZZZ)Z

    move-result p0

    return p0
.end method

.method public static expandScope(Ljava/lang/String;Z)Z
    .locals 0

    invoke-static {p0, p1}, Laurabuyfix/SeamlessPlus;->expandScopeOrig(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method


