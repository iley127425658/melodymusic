.class public final Laurabuyfix/SettingsMenu;
.super Ljava/lang/Object;
.source "SettingsMenu.java"


# static fields
.field private static volatile sLyricBuilder:Ljava/lang/Object;

.field private static volatile sLyricCard:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendLyricCard(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 14

    const-string p1, "m0"

    if-nez p0, :cond_0

    return-void

    .line 47
    :cond_0
    :try_start_0
    sget-object v0, Laurabuyfix/SettingsMenu;->sLyricCard:Ljava/lang/Object;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "rg3"

    .line 49
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    :try_start_1
    new-array v8, v4, [Ljava/lang/Class;

    aput-object v1, v8, v7

    .line 52
    const-class v9, Ljava/lang/Object;

    aput-object v9, v8, v6

    const-string v9, "cd2"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v8, v3

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v2

    invoke-virtual {v1, p1, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v8, v5

    :goto_0
    if-nez v8, :cond_6

    .line 56
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v9, v1

    move v10, v7

    :goto_1
    if-ge v10, v9, :cond_6

    aget-object v11, v1, v10

    .line 57
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    goto :goto_2

    .line 58
    :cond_2
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v12

    .line 59
    array-length v13, v12

    if-eq v13, v4, :cond_3

    goto :goto_2

    .line 60
    :cond_3
    aget-object v13, v12, v7

    invoke-virtual {v13, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    goto :goto_2

    .line 61
    :cond_4
    aget-object v12, v12, v3

    invoke-virtual {v12, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_5

    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_5
    move-object v8, v11

    :cond_6
    if-nez v8, :cond_7

    return-void

    .line 67
    :cond_7
    invoke-virtual {v8, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array p1, v4, [Ljava/lang/Object;

    aput-object p0, p1, v7

    aput-object v5, p1, v6

    aput-object v0, p1, v3

    .line 68
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, p1, v2

    invoke-virtual {v8, v5, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    .line 70
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "appendLyricCard skipped: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AuraSettings"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void
.end method

.method public static captureLyricCard(Ljava/lang/Object;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 38
    :try_start_0
    sput-object p0, Laurabuyfix/SettingsMenu;->sLyricCard:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static captureLyricCardBuilder(Ljava/lang/Object;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 19
    sput-object p0, Laurabuyfix/SettingsMenu;->sLyricBuilder:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static ensureLyricCard(Ljava/lang/Object;)V
    .locals 6

    .line 24
    sget-object v0, Laurabuyfix/SettingsMenu;->sLyricCard:Ljava/lang/Object;

    if-eqz v0, :cond_1

    sget-object v0, Laurabuyfix/SettingsMenu;->sLyricBuilder:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_0

    .line 26
    :cond_0
    :try_start_0
    sget-object v0, Laurabuyfix/SettingsMenu;->sLyricBuilder:Ljava/lang/Object;

    .line 27
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "b"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 28
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    .line 29
    sput-object p0, Laurabuyfix/SettingsMenu;->sLyricBuilder:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ensureLyricCard skipped: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraSettings"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private static fieldObj(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 87
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    .line 88
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 89
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fieldStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 76
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v1, 0x1

    .line 77
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 78
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 79
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public static transform(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    const-string v0, "experimental_features"

    const-string v2, "desktop_widget_settings"

    const-string v3, "c"

    const-string v4, "g"

    .line 97
    :try_start_0
    instance-of v5, v1, Ljava/util/List;

    if-nez v5, :cond_0

    return-object v1

    .line 98
    :cond_0
    move-object v5, v1

    check-cast v5, Ljava/util/List;

    const-string v6, "xc6"

    .line 99
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "i"

    .line 100
    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const-string v9, "bd6"

    .line 101
    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    const-string v10, "yc6"

    .line 102
    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    const-string v11, "b"

    .line 103
    invoke-virtual {v10, v11}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v11

    const/4 v12, 0x7

    new-array v13, v12, [Ljava/lang/Class;

    .line 104
    const-class v14, Ljava/lang/String;

    const/4 v15, 0x0

    aput-object v14, v13, v15

    const/4 v14, 0x1

    aput-object v6, v13, v14

    const-class v6, Ljava/lang/String;

    const/16 v16, 0x2

    aput-object v6, v13, v16

    const-class v6, Ljava/lang/String;

    const/16 v17, 0x3

    aput-object v6, v13, v17

    const-class v6, Ljava/util/List;

    const/16 v18, 0x4

    aput-object v6, v13, v18

    const-class v6, Ljava/util/List;

    const/16 v19, 0x5

    aput-object v6, v13, v19

    const/4 v6, 0x6

    aput-object v9, v13, v6

    invoke-virtual {v10, v13}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v9

    .line 106
    new-instance v10, Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v13

    add-int/2addr v13, v14

    invoke-direct {v10, v13}, Ljava/util/ArrayList;-><init>(I)V

    .line 108
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v13, v8

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_1

    move-object/from16 v21, v2

    move v2, v12

    move v12, v6

    goto/16 :goto_6

    .line 110
    :cond_1
    invoke-static {v8, v4}, Laurabuyfix/SettingsMenu;->fieldObj(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v14, "a"

    if-eqz v6, :cond_2

    .line 111
    :try_start_1
    invoke-static {v6, v14}, Laurabuyfix/SettingsMenu;->fieldStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    .line 112
    :goto_1
    invoke-static {v8, v14}, Laurabuyfix/SettingsMenu;->fieldStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 113
    invoke-static {v8, v3}, Laurabuyfix/SettingsMenu;->fieldStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 114
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_4

    .line 115
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_4

    move-object/from16 v21, v2

    const-string v2, "\u684c\u9762\u5c0f\u90e8\u4ef6"

    .line 116
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    goto :goto_3

    :cond_4
    move-object/from16 v21, v2

    :goto_2
    const/4 v2, 0x1

    .line 117
    :goto_3
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 118
    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "\u5b9e\u9a8c\u6027\u529f\u80fd"

    .line 119
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_4

    :cond_5
    const/4 v6, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v6, 0x1

    :goto_5
    if-eqz v6, :cond_7

    const/4 v2, 0x7

    const/4 v12, 0x6

    goto :goto_6

    :cond_7
    if-eqz v2, :cond_8

    const/4 v2, 0x7

    new-array v6, v2, [Ljava/lang/Object;

    .line 123
    invoke-static {v8, v14}, Laurabuyfix/SettingsMenu;->fieldObj(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x0

    aput-object v12, v6, v13

    const/4 v12, 0x1

    aput-object v7, v6, v12

    .line 125
    invoke-static {v8, v3}, Laurabuyfix/SettingsMenu;->fieldObj(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    aput-object v12, v6, v16

    const-string v12, "d"

    .line 126
    invoke-static {v8, v12}, Laurabuyfix/SettingsMenu;->fieldObj(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    aput-object v12, v6, v17

    const-string v12, "e"

    .line 127
    invoke-static {v8, v12}, Laurabuyfix/SettingsMenu;->fieldObj(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    aput-object v12, v6, v18

    const-string v12, "f"

    .line 128
    invoke-static {v8, v12}, Laurabuyfix/SettingsMenu;->fieldObj(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    aput-object v12, v6, v19

    .line 129
    invoke-static {v8, v4}, Laurabuyfix/SettingsMenu;->fieldObj(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    const/4 v12, 0x6

    aput-object v8, v6, v12

    .line 122
    invoke-virtual {v9, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    goto :goto_6

    :cond_8
    const/4 v2, 0x7

    const/4 v12, 0x6

    .line 133
    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6
    move v6, v12

    const/4 v8, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    move v12, v2

    move-object/from16 v2, v21

    goto/16 :goto_0

    :cond_9
    if-eqz v13, :cond_d

    const/4 v0, -0x1

    const/4 v2, 0x0

    .line 138
    :goto_7
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_b

    .line 139
    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v7, :cond_a

    move v0, v2

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_b
    if-ltz v0, :cond_c

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 144
    invoke-interface {v10, v0, v13}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_8

    :cond_c
    const/4 v0, 0x0

    .line 146
    invoke-interface {v10, v0, v13}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 150
    :cond_d
    :goto_8
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 151
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "addAll"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/util/Collection;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 152
    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "transform skipped: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "AuraSettings"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method
