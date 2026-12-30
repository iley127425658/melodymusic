.class public final Laurabuyfix/SettingsDedup;
.super Ljava/lang/Object;
.source "SettingsDedup.java"


# static fields
.field private static final DROP_IDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DROP_ROUTES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DROP_TITLES:Ljava/util/Set;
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
    .registers 17

    .line 12
    new-instance v0, Ljava/util/HashSet;

    const-string v12, "player_open_notification"

    const-string v13, "player_show_audio_info"

    const-string v1, "nav_vertical_offset"

    const-string v2, "back_maximum"

    const-string v3, "seamless_speed"

    const-string v4, "seamless_dim"

    const-string v5, "search_fullscreen_background_blur"

    const-string v6, "search_fullscreen_background_opacity"

    const-string v7, "search_fullscreen_background_darken"

    const-string v8, "performance_monitor"

    const-string v9, "crash_logs"

    const-string v10, "diagnostics"

    const-string v11, "diagnostics_center"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Laurabuyfix/SettingsDedup;->DROP_IDS:Ljava/util/Set;

    .line 18
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "player_open_notification"

    const-string v2, "player_show_audio_info"

    const-string v3, "performance_monitor"

    const-string v4, "crash_logs"

    const-string v5, "diagnostics"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Laurabuyfix/SettingsDedup;->DROP_ROUTES:Ljava/util/Set;

    .line 21
    new-instance v0, Ljava/util/HashSet;

    const-string v15, "\u5d29\u6e83\u65e5\u5fd7"

    const-string v16, "\u8bca\u65ad\u4e0e\u5bfc\u51fa"

    const-string v1, "\u5e95\u90e8\u5bfc\u822a\u680f\u5782\u76f4\u504f\u79fb"

    const-string v2, "\u9884\u6d4b\u6027\u8fd4\u56de\u52a8\u753b\u6700\u5927\u8fdb\u5ea6"

    const-string v3, "\u52a8\u753b\u901f\u7387"

    const-string v4, "\u80cc\u666f\u538b\u6697"

    const-string v5, "\u5168\u5c4f\u80cc\u666f\u6a21\u7cca"

    const-string v6, "\u5168\u5c4f\u80cc\u666f\u4e0d\u900f\u660e\u5ea6"

    const-string v7, "\u5168\u5c4f\u80cc\u666f\u538b\u6697"

    const-string v8, "\u767b\u5f55\u5065\u5eb7\u4e0e\u5f02\u5e38\u8bb0\u5f55"

    const-string v9, "ListenBrainz \u542c\u6b4c\u4e0a\u62a5"

    const-string v10, "\u9010\u5b57\u6b4c\u8bcd"

    const-string v11, "\u524d\u594f\u7b49\u5f85\u7701\u7565\u53f7"

    const-string v12, "\u4ece\u5a92\u4f53\u901a\u77e5\u8fdb\u5165\u65f6\u663e\u793a\u6b63\u5728\u64ad\u653e\u754c\u9762"

    const-string v13, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u663e\u793a\u97f3\u9891\u4fe1\u606f"

    const-string v14, "\u6027\u80fd\u7edf\u8ba1"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Laurabuyfix/SettingsDedup;->DROP_TITLES:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/reflect/Constructor<",
            "*>;",
            "Ljava/lang/reflect/Constructor<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v0, p1

    move-object v1, p2

    move-object/from16 v9, p5

    move-object/from16 v10, p7

    move-object/from16 v5, p8

    move-object/from16 v11, p9

    move-object/from16 v2, p12

    .line 35
    const-string v12, "\n"

    :try_start_e
    invoke-interface {p1, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_91

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    goto :goto_91

    :cond_2d
    if-eqz p11, :cond_34

    move-object/from16 v4, p10

    move-object/from16 v3, p11

    goto :goto_37

    :cond_34
    move-object/from16 v3, p10

    move-object v4, v3

    .line 36
    :goto_37
    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 37
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 38
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_4c

    .line 39
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    :cond_4c
    array-length v3, v2

    const/4 v4, 0x0

    :goto_4e
    if-ge v4, v3, :cond_58

    aget-object v8, v2, v4

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_4e

    .line 41
    :cond_58
    filled-new-array/range {p9 .. p9}, [Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, p4

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, p3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, p0

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    invoke-interface {p1, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_90
    .catchall {:try_start_e .. :try_end_90} :catchall_91

    nop

    :catchall_91
    :cond_91
    :goto_91
    return-void
.end method

.method private static appendCustomEntries(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Z)V
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 50
    :try_start_0
    const-string v0, "xc6"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 52
    const-string v1, "yc6"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_13
    const/4 v5, 0x0

    if-ge v4, v2, :cond_2f

    aget-object v6, v1, v4

    .line 53
    invoke-virtual {v6}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x7

    if-ne v7, v8, :cond_2c

    invoke-virtual {v6}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v3

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_2c

    move-object v1, v6

    goto :goto_30

    :cond_2c
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_2f
    move-object v1, v5

    .line 58
    :goto_30
    const-string v2, "bd6"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    if-nez v1, :cond_43

    return-void

    .line 60
    :cond_43
    const-string v3, "k"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 61
    const-string v4, "j"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 63
    const-string v10, "ab_advanced_page"

    const-string v12, "\u9ad8\u7ea7"

    const-string v13, "\u9ad8\u5237\u3001\u6df7\u97f3\u3001\u8c03\u8bd5\u4e0e Shizuku \u8bbe\u7f6e"

    const-string v14, "advanced_settings"

    const-string v15, "\u9ad8\u7ea7"

    const-string v16, "\u9ad8\u7ea7\u8bbe\u7f6e"

    const-string v17, "\u9ad8\u7ea7"

    const-string v18, "\u9ad8\u5237"

    const-string v19, "\u6df7\u97f3"

    const-string v20, "\u8c03\u8bd5"

    const-string v21, "Shizuku"

    const-string v22, "\u5b9e\u9a8c\u5ba4"

    const-string v23, "\u8fdb\u9636"

    filled-new-array/range {v17 .. v23}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    if-eqz p3, :cond_84

    return-void

    .line 67
    :cond_84
    const-string v10, "ab_hub_cut"

    const-string v12, "\u5207\u6b4c\u9884\u70ed\u4e0e\u961f\u5217\u52a0\u901f"

    const-string v13, "\u9884\u53d6\u4e0b\u9996\u97f3\u9891\u4e0e\u5c01\u9762\uff0c\u8fde\u7eed\u5feb\u5207\u81ea\u52a8\u4e22\u5f03\u8fc7\u671f\u4efb\u52a1"

    const-string v14, "now_playing_settings"

    const-string v15, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u8bbe\u7f6e"

    const-string v16, "\u64ad\u653e\u4e0e\u961f\u5217"

    const-string v17, "\u9884\u70ed"

    const-string v18, "\u9884\u53d6"

    const-string v19, "\u5207\u6b4c"

    const-string v20, "\u7f13\u5b58"

    const-string v21, "\u5c01\u9762"

    const-string v22, "\u9884\u52a0\u8f7d"

    const-string v23, "\u79d2\u5207"

    const-string v24, "prefetch"

    const-string v25, "preload"

    filled-new-array/range {v17 .. v25}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 69
    const-string v10, "ab_hub_resume"

    const-string v12, "\u542f\u52a8\u81ea\u52a8\u7eed\u64ad"

    const-string v13, "\u975e\u624b\u52a8\u6682\u505c\u7684\u60c5\u51b5\u4e0b\uff0c\u4e0b\u6b21\u6253\u5f00\u81ea\u52a8\u6062\u590d\u64ad\u653e\u4e0e\u8fdb\u5ea6"

    const-string v14, "now_playing_settings"

    const-string v15, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u8bbe\u7f6e"

    const-string v16, "\u64ad\u653e\u4e0e\u961f\u5217"

    const-string v4, "\u81ea\u52a8\u64ad\u653e"

    const-string v5, "\u7eed\u64ad"

    const-string v6, "\u6062\u590d\u64ad\u653e"

    const-string v7, "\u5f00\u673a\u64ad\u653e"

    const-string v8, "\u81ea\u52a8\u7eed\u64ad"

    const-string v9, "resume"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 71
    const-string v10, "ab_hub_ambient"

    const-string v12, "\u4f34\u542c\u6c1b\u56f4\u58f0"

    const-string v13, "\u73af\u5883\u58f0\u4e0e\u80cc\u666f\u97f3\u6df7\u97f3\uff0c\u96e8\u58f0\u3001\u9ed1\u80f6\u3001\u7bdd\u706b\u4f34\u542c"

    const-string v14, "now_playing_settings"

    const-string v15, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u8bbe\u7f6e"

    const-string v16, "\u4f34\u542c\u6c1b\u56f4"

    const-string v17, "\u73af\u5883\u58f0"

    const-string v18, "\u96e8\u58f0"

    const-string v19, "\u7bdd\u706b"

    const-string v20, "\u9ed1\u80f6"

    const-string v21, "\u80cc\u666f\u97f3"

    const-string v22, "\u767d\u566a\u97f3"

    const-string v23, "\u4f34\u542c"

    const-string v24, "\u6c1b\u56f4"

    const-string v25, "ambient"

    filled-new-array/range {v17 .. v25}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 73
    const-string v10, "ab_hub_kugoufix"

    const-string v12, "\u9177\u72d7\u94fe\u63a5\u4fee\u590d"

    const-string v13, "\u589e\u5f3a\u9177\u72d7\u6982\u5ff5\u7248\u5206\u4eab\u94fe\u63a5\u89e3\u6790"

    const-string v14, "now_playing_settings"

    const-string v15, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u8bbe\u7f6e"

    const-string v16, "\u97f3\u6e90\u4e0e\u767b\u5f55"

    const-string v4, "\u9177\u72d7"

    const-string v5, "\u6982\u5ff5\u7248"

    const-string v6, "\u94fe\u63a5"

    const-string v7, "\u5206\u4eab\u89e3\u6790"

    const-string v8, "kugou"

    filled-new-array {v4, v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v0

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 75
    const-string v10, "ab_hub_login"

    const-string v12, "\u4e09\u5e73\u53f0\u767b\u5f55\u72b6\u6001"

    const-string v13, "QQ \u97f3\u4e50 / \u9177\u72d7\u6982\u5ff5\u7248 / \u7f51\u6613\u4e91\u97f3\u4e50\u767b\u5f55\u7ba1\u7406\u4e0e\u81ea\u68c0"

    const-string v14, "now_playing_settings"

    const-string v15, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u8bbe\u7f6e"

    const-string v16, "\u97f3\u6e90\u4e0e\u767b\u5f55"

    const-string v17, "\u767b\u5f55"

    const-string v18, "\u8d26\u53f7"

    const-string v19, "qq\u97f3\u4e50"

    const-string v20, "\u7f51\u6613\u4e91"

    const-string v21, "\u9177\u72d7"

    const-string v22, "cookie"

    const-string v23, "\u626b\u7801\u767b\u5f55"

    const-string v24, "\u767b\u5f55\u6001"

    const-string v25, "\u4f1a\u5458"

    const-string v26, "\u81ea\u68c0"

    filled-new-array/range {v17 .. v26}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v0

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 77
    const-string v10, "ab_hub_120hz"

    const-string v12, "\u5f3a\u5236\u9ad8\u5237\u65b0\u7387"

    const-string v13, "\u5f00\u542f\u540e\u5217\u8868\u4e0e\u52a8\u753b\u66f4\u6d41\u7545\uff08\u5207\u6362\u540e\u91cd\u8fdb\u8bbe\u7f6e\u751f\u6548\uff09"

    const-string v14, "advanced_settings"

    const-string v15, "\u9ad8\u7ea7"

    const-string v16, "\u6027\u80fd\u4e0e\u529f\u8017"

    const-string v4, "\u9ad8\u5237"

    const-string v5, "120hz"

    const-string v6, "\u5237\u65b0\u7387"

    const-string v7, "\u5e27\u7387"

    const-string v8, "\u9ad8\u5e27\u7387"

    const-string v9, "\u6d41\u7545\u5ea6"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 79
    const-string v10, "ab_bg_power"

    const-string v12, "\u540e\u53f0\u529f\u8017\u4e0e\u5185\u5b58\u81ea\u9002\u5e94"

    const-string v13, "\u5207\u5230\u540e\u53f0\u6216\u9501\u5c4f\u65f6\u6682\u505c\u52a8\u6001\u5c01\u9762\u4e0e\u9640\u87ba\u4eea\u91c7\u6837\uff0c\u667a\u80fd\u6536\u62e2\u5c01\u9762\u7f13\u5b58"

    const-string v14, "advanced_settings"

    const-string v15, "\u9ad8\u7ea7"

    const-string v16, "\u6027\u80fd\u4e0e\u529f\u8017"

    const-string v17, "\u540e\u53f0\u7701\u7535"

    const-string v18, "\u529f\u8017"

    const-string v19, "\u8017\u7535"

    const-string v20, "\u5185\u5b58"

    const-string v21, "\u4f4e\u5185\u5b58"

    const-string v22, "\u9640\u87ba\u4eea"

    const-string v23, "\u52a8\u6001\u5c01\u9762\u6682\u505c"

    const-string v24, "\u7701\u7535"

    filled-new-array/range {v17 .. v24}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 81
    const-string v10, "ab_hub_dim"

    const-string v12, "\u4e00\u955c\u538b\u6697\u5e73\u6ed1\u8fc7\u6e21"

    const-string v13, "\u80cc\u666f\u538b\u6697\u968f\u5c55\u5f00\u8fdb\u5ea6\u5e73\u6ed1\u6e10\u663e\uff0c\u5173\u95ed\u5219\u6062\u590d\u7ebf\u6027\u8fc7\u6e21"

    const-string v14, "advanced_settings"

    const-string v15, "\u9ad8\u7ea7"

    const-string v16, "\u52a8\u753b"

    const-string v4, "\u538b\u6697"

    const-string v5, "\u4e00\u955c\u5c55\u5f00"

    const-string v6, "\u4eae\u5ea6"

    const-string v7, "\u6697\u5316"

    const-string v8, "\u8fc7\u6e21"

    const-string v9, "\u5c55\u5f00\u52a8\u753b"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 83
    const-string v10, "ab_hub_mixv3"

    const-string v12, "\u667a\u80fd\u6df7\u97f3"

    const-string v13, "\u6df7\u97f3\u603b\u5f00\u5173\u4e0e\u8fc7\u6e21\u65f6\u957f\u3001\u6de1\u5316\u5f3a\u5ea6\u7edf\u4e00\u8bbe\u7f6e"

    const-string v14, "advanced_settings"

    const-string v15, "\u9ad8\u7ea7"

    const-string v16, "\u6df7\u97f3"

    const-string v17, "\u6df7\u97f3"

    const-string v18, "\u4ea4\u53c9\u6de1\u5316"

    const-string v19, "\u6df7\u97f3\u54cd\u5ea6"

    const-string v20, "\u54cd\u5ea6\u4fdd\u62a4"

    const-string v21, "\u8fc7\u6e21\u65f6\u957f"

    const-string v22, "\u6de1\u5316\u5f3a\u5ea6"

    const-string v23, "\u667a\u80fd\u6df7\u97f3"

    const-string v24, "crossfade"

    filled-new-array/range {v17 .. v24}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 85
    const-string v10, "ab_viz_pos"

    const-string v12, "\u663e\u793a\u4f4d\u7f6e"

    const-string v13, "\u97f3\u9891\u53ef\u89c6\u5316\uff1a\u8fdb\u5ea6\u6761\u4e0a\u65b9 / \u8fdb\u5ea6\u6761\u4e0a\u4e0b"

    const-string v14, "now_playing_settings"

    const-string v15, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u8bbe\u7f6e"

    const-string v16, "\u5916\u89c2\u4e0e\u52a8\u6548"

    const-string v4, "\u53ef\u89c6\u5316\u4f4d\u7f6e"

    const-string v5, "\u9891\u8c31\u4f4d\u7f6e"

    const-string v6, "\u8fdb\u5ea6\u6761\u4e0a\u65b9"

    const-string v7, "\u8fdb\u5ea6\u6761\u4e0a\u4e0b"

    const-string v8, "\u5f8b\u52a8\u4f4d\u7f6e"

    filled-new-array {v4, v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 87
    const-string v10, "ab_viz_render"

    const-string v12, "\u6e32\u67d3\u65b9\u5f0f"

    const-string v13, "\u97f3\u9891\u53ef\u89c6\u5316\uff1a\u5c01\u9762\u9b54\u6cd5\u8272 / \u7fe1\u7fe0\u6d41\u5149 / \u7eaf\u767d\u51c0\u900f"

    const-string v14, "now_playing_settings"

    const-string v15, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u8bbe\u7f6e"

    const-string v16, "\u5916\u89c2\u4e0e\u52a8\u6548"

    const-string v4, "\u53ef\u89c6\u5316\u6e32\u67d3"

    const-string v5, "\u5c01\u9762\u9b54\u6cd5\u8272"

    const-string v6, "\u7fe1\u7fe0\u6d41\u5149"

    const-string v7, "\u7eaf\u767d\u51c0\u900f"

    const-string v8, "\u9891\u8c31\u914d\u8272"

    filled-new-array {v4, v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 89
    const-string v10, "ab_viz_style"

    const-string v12, "\u5f8b\u52a8\u6837\u5f0f"

    const-string v13, "\u97f3\u9891\u53ef\u89c6\u5316\uff1a\u5706\u89d2\u67f1\u5f8b\u52a8 / \u4e1d\u7ef8\u6d41\u5149\u5e26 / \u8df3\u8dc3\u5149\u70b9\u9635 / LED\u65b9\u683c\u9891\u8c31"

    const-string v14, "now_playing_settings"

    const-string v15, "\u6b63\u5728\u64ad\u653e\u754c\u9762\u8bbe\u7f6e"

    const-string v16, "\u5916\u89c2\u4e0e\u52a8\u6548"

    const-string v17, "\u5f8b\u52a8\u6837\u5f0f"

    const-string v18, "\u9891\u8c31\u6837\u5f0f"

    const-string v19, "\u5706\u89d2\u67f1"

    const-string v20, "\u6d41\u5149\u5e26"

    const-string v21, "\u5149\u70b9"

    const-string v22, "led\u9891\u8c31"

    const-string v23, "\u53ef\u89c6\u5316\u6837\u5f0f"

    filled-new-array/range {v17 .. v23}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v3

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 91
    const-string v10, "ab_aa_artist"

    const-string v12, "\u6b4c\u624b\u9875\u663e\u793a\u5b57\u6bb5"

    const-string v13, "\u7b80\u4ecb / \u5730\u533a / \u98ce\u683c / \u51fa\u9053\u5e74\u4efd / \u4f5c\u54c1\u6570\u91cf\u5f00\u5173"

    const-string v14, "artist_album_settings"

    const-string v15, "\u827a\u672f\u5bb6\u4e0e\u4e13\u8f91"

    const-string v16, "\u827a\u672f\u5bb6\u4e0e\u4e13\u8f91"

    const-string v17, "\u6b4c\u624b\u7b80\u4ecb"

    const-string v18, "\u5730\u533a"

    const-string v19, "\u98ce\u683c"

    const-string v20, "\u66f2\u98ce"

    const-string v21, "\u51fa\u9053\u5e74\u4efd"

    const-string v22, "\u4f5c\u54c1\u6570\u91cf"

    const-string v23, "\u6b4c\u624b\u8d44\u6599"

    const-string v24, "\u827a\u672f\u5bb6\u5b57\u6bb5"

    filled-new-array/range {v17 .. v24}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v0

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 93
    const-string v10, "ab_aa_album"

    const-string v12, "\u4e13\u8f91\u9875\u663e\u793a\u5b57\u6bb5"

    const-string v13, "\u53d1\u884c\u65e5\u671f / \u66f2\u98ce / \u65f6\u957f / \u5531\u7247\u516c\u53f8 / \u7248\u6743\u4fe1\u606f\u5f00\u5173"

    const-string v14, "artist_album_settings"

    const-string v15, "\u827a\u672f\u5bb6\u4e0e\u4e13\u8f91"

    const-string v16, "\u827a\u672f\u5bb6\u4e0e\u4e13\u8f91"

    const-string v3, "\u53d1\u884c\u65e5\u671f"

    const-string v4, "\u66f2\u98ce"

    const-string v5, "\u4e13\u8f91\u65f6\u957f"

    const-string v6, "\u5531\u7247\u516c\u53f8"

    const-string v7, "\u7248\u6743\u4fe1\u606f"

    const-string v8, "\u5382\u724c"

    const-string v9, "\u4e13\u8f91\u5b57\u6bb5"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v0

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 95
    const-string v10, "ab_aa_ph"

    const-string v12, "\u65e0\u56fe\u5360\u4f4d\u6837\u5f0f"

    const-string v13, "\u4e13\u8f91\u6216\u6b4c\u624b\u65e0\u5c01\u9762\u65f6\u663e\u793a\uff1a\u9ed8\u8ba4\u526a\u5f71 / \u9996\u5b57\u6bcd\u5360\u4f4d / \u6b4c\u624b\u827a\u672f\u5b57"

    const-string v14, "artist_album_settings"

    const-string v15, "\u827a\u672f\u5bb6\u4e0e\u4e13\u8f91"

    const-string v16, "\u827a\u672f\u5bb6\u4e0e\u4e13\u8f91"

    const-string v3, "\u5360\u4f4d"

    const-string v4, "\u9ed8\u8ba4\u526a\u5f71"

    const-string v5, "\u9996\u5b57\u6bcd\u5360\u4f4d"

    const-string v6, "\u6b4c\u624b\u827a\u672f\u5b57"

    const-string v7, "\u65e0\u5c01\u9762"

    const-string v8, "\u7f3a\u56fe"

    const-string v9, "placeholder"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    move-result-object v17

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object v8, v1

    move-object v9, v2

    move-object v11, v0

    invoke-static/range {v5 .. v17}, Laurabuyfix/SettingsDedup;->addOne(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_2fc
    .catchall {:try_start_0 .. :try_end_2fc} :catchall_2fc

    :catchall_2fc
    return-void
.end method

.method public static applyOrig(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 103
    const-string v0, "a"

    :try_start_2
    instance-of v1, p0, Ljava/util/List;

    if-nez v1, :cond_7

    return-object p0

    .line 104
    :cond_7
    move-object v1, p0

    check-cast v1, Ljava/util/List;

    .line 105
    invoke-static {v1}, Laurabuyfix/SettingsDedup;->filterExisting(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v1

    .line 106
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 107
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 108
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1c
    :goto_1c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 109
    invoke-static {v5, v0}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 110
    const-string v7, "c"

    invoke-static {v5, v7}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 111
    const-string v8, "g"

    invoke-static {v5, v8}, Laurabuyfix/SettingsDedup;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v0}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v6, :cond_3f

    .line 112
    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3f
    if-eqz v5, :cond_1c

    if-eqz v7, :cond_1c

    .line 113
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_5b
    const/4 v0, 0x1

    .line 116
    invoke-static {v1, v2, v3, v0}, Laurabuyfix/SettingsDedup;->appendCustomEntries(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Z)V

    .line 117
    invoke-static {v1}, Laurabuyfix/SettingsDedup;->toFn3(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0
    :try_end_63
    .catchall {:try_start_2 .. :try_end_63} :catchall_63

    :catchall_63
    return-object p0
.end method

.method public static applyIndexOrig(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 125
    const-string v0, "a"

    :try_start_2
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_e

    move-object v1, p0

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Laurabuyfix/SettingsDedup;->filterExisting(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_13

    :cond_e
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 126
    :goto_13
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 127
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 128
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_21
    :goto_21
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_60

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 129
    invoke-static {v5, v0}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 130
    const-string v7, "c"

    invoke-static {v5, v7}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 131
    const-string v8, "g"

    invoke-static {v5, v8}, Laurabuyfix/SettingsDedup;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v0}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v6, :cond_44

    .line 132
    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_44
    if-eqz v5, :cond_21

    if-eqz v7, :cond_21

    .line 133
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :cond_60
    const/4 v0, 0x0

    .line 135
    invoke-static {v1, v2, v3, v0}, Laurabuyfix/SettingsDedup;->appendCustomEntries(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Z)V

    .line 136
    invoke-static {v1}, Laurabuyfix/SettingsDedup;->toFn3(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0
    :try_end_68
    .catchall {:try_start_2 .. :try_end_68} :catchall_68

    :catchall_68
    return-object p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 145
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v1, 0x1

    .line 146
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 147
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_4 .. :try_end_14} :catchall_15

    return-object p0

    :catchall_15
    return-object v0
.end method

.method private static filterExisting(Ljava/util/List;)Ljava/util/ArrayList;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 160
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 161
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 162
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_17
    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_24

    goto :goto_17

    .line 164
    :cond_24
    const-string v4, "a"

    invoke-static {v3, v4}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 165
    const-string v6, "c"

    invoke-static {v3, v6}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 166
    const-string v7, "g"

    invoke-static {v3, v7}, Laurabuyfix/SettingsDedup;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7, v4}, Laurabuyfix/SettingsDedup;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v5, :cond_45

    .line 167
    sget-object v7, Laurabuyfix/SettingsDedup;->DROP_IDS:Ljava/util/Set;

    invoke-interface {v7, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_45

    goto :goto_17

    :cond_45
    if-eqz v4, :cond_50

    .line 168
    sget-object v7, Laurabuyfix/SettingsDedup;->DROP_ROUTES:Ljava/util/Set;

    invoke-interface {v7, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_50

    goto :goto_17

    :cond_50
    if-eqz v6, :cond_5f

    .line 169
    sget-object v7, Laurabuyfix/SettingsDedup;->DROP_TITLES:Ljava/util/Set;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5f

    goto :goto_17

    :cond_5f
    const/4 v7, 0x1

    if-eqz v5, :cond_73

    .line 172
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_73

    .line 173
    invoke-virtual {v1, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_70

    move v5, v7

    goto :goto_74

    .line 174
    :cond_70
    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_73
    const/4 v5, 0x0

    :goto_74
    if-nez v5, :cond_ac

    if-eqz v4, :cond_ac

    .line 176
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_ac

    if-eqz v6, :cond_ac

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_ac

    .line 177
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 178
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a9

    goto :goto_ad

    .line 179
    :cond_a9
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_ac
    move v7, v5

    :goto_ad
    if-nez v7, :cond_17

    .line 181
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_17

    :cond_b4
    return-object v0
.end method

.method private static strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 154
    invoke-static {p0, p1}, Laurabuyfix/SettingsDedup;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 155
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_b

    check-cast p0, Ljava/lang/String;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method private static toFn3(Ljava/util/List;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 188
    const-string v0, "fn3"

    :try_start_2
    const-string v1, "xx0"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "q"

    const-class v3, Ljava/util/List;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 189
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2
    :try_end_27
    .catchall {:try_start_2 .. :try_end_27} :catchall_2a

    if-eqz v2, :cond_2a

    return-object v1

    .line 192
    :catchall_2a
    :cond_2a
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 193
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 194
    const-class v2, Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "add"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 195
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_58
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    :cond_6a
    return-object v1
.end method

.method public static apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    invoke-static {p0}, Laurabuyfix/SettingsCleanPatch;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public static applyIndex(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    invoke-static {p0}, Laurabuyfix/SettingsCleanPatch;->applyIndex(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method


