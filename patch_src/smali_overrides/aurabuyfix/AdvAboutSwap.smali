.class public final Laurabuyfix/AdvAboutSwap;
.super Ljava/lang/Object;
.source "AdvAboutSwap.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AdvAboutSwap"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAboutHomeItem(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    .line 44
    const-string v0, "AdvAboutSwap"

    if-nez p0, :cond_5

    return-void

    .line 45
    :cond_5
    :try_start_5
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardReflPublic()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_8

    .line 46
    :catchall_8
    :try_start_8
    sget-object v1, Laurabuyfix/SettingsModPatch;->mH21D:Ljava/lang/reflect/Method;

    if-nez v1, :cond_12

    .line 47
    const-string p0, "mH21D is null"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 49
    :cond_12
    invoke-static {}, Laurabuyfix/AdvAboutSwap;->getHomeSb6()Ljava/lang/Object;

    move-result-object v2

    .line 50
    invoke-static {v2}, Laurabuyfix/AdvAboutSwap;->buildAboutIcon(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 51
    new-instance v3, Laurabuyfix/AdvAboutSwap$2;

    invoke-direct {v3, p1}, Laurabuyfix/AdvAboutSwap$2;-><init>(Ljava/lang/Object;)V

    invoke-static {v3}, Laurabuyfix/SettingsModPatch;->makeSafeLc2(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object p1

    .line 58
    new-instance v3, Laurabuyfix/AdvAboutSwap$3;

    invoke-direct {v3, v1, v2, p1}, Laurabuyfix/AdvAboutSwap$3;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x6b612021

    invoke-static {p1, v3}, Laurabuyfix/SettingsModPatch;->makeJ21Obj(ILaurabuyfix/SettingsModPatch$ItemBody;)Ljava/lang/Object;

    move-result-object p1

    .line 73
    const-class v1, Laurabuyfix/SettingsModPatch;

    const-string v2, "mSn7I"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 74
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v2, 0x0

    .line 75
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    if-eqz v1, :cond_50

    .line 78
    new-instance v2, Laurabuyfix/AdvAboutSwap$4;

    invoke-direct {v2, v1, p1}, Laurabuyfix/AdvAboutSwap$4;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    const p1, 0x6b612020

    invoke-static {p1, v2}, Laurabuyfix/SettingsModPatch;->makeJ21Obj(ILaurabuyfix/SettingsModPatch$ItemBody;)Ljava/lang/Object;

    move-result-object p1

    .line 92
    :cond_50
    const-string v1, "ab_home_about_entry"

    const/4 v2, 0x0

    invoke-static {p0, v1, p1, v2}, Laurabuyfix/SettingsModPatch;->callRg3M0(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_56
    .catchall {:try_start_8 .. :try_end_56} :catchall_57

    goto :goto_5d

    :catchall_57
    move-exception p0

    .line 94
    const-string p1, "addAboutHomeItem err"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5d
    return-void
.end method

.method public static advClick(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 28
    :try_start_0
    new-instance v0, Laurabuyfix/AdvAboutSwap$1;

    invoke-direct {v0, p0}, Laurabuyfix/AdvAboutSwap$1;-><init>(Ljava/lang/Object;)V

    .line 34
    invoke-static {v0}, Laurabuyfix/SettingsModPatch;->makeSafeLc2(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object p0

    :catchall_a
    move-exception p0

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "advClick err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AdvAboutSwap"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static advIconOr(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 15
    :try_start_0
    const-class v0, Laurabuyfix/SettingsModPatch;

    const-string v1, "buildHomeIcon"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 17
    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_14

    if-eqz v0, :cond_28

    return-object v0

    :catchall_14
    move-exception v0

    .line 20
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "advIconOr err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdvAboutSwap"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    return-object p0
.end method

.method private static buildAboutIcon(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    const/4 v0, 0x0

    .line 110
    :try_start_1
    const-string v1, "nm2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "V"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_91

    .line 112
    const-string v2, "xy2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 113
    const-string v3, "jv6"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "a"

    const-string v5, "ge7"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 114
    const-string v3, "n74"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 116
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_43
    const/4 v6, 0x1

    if-ge v5, v4, :cond_73

    aget-object v7, v3, v5

    .line 117
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "a0"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_55

    goto :goto_70

    .line 118
    :cond_55
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 119
    array-length v9, v8

    const/4 v10, 0x4

    if-ne v9, v10, :cond_70

    aget-object v9, v8, v6

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_70

    const/4 v9, 0x2

    aget-object v9, v8, v9

    if-ne v9, v2, :cond_70

    const/4 v9, 0x3

    aget-object v8, v8, v9

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_70

    goto :goto_74

    :cond_70
    :goto_70
    add-int/lit8 v5, v5, 0x1

    goto :goto_43

    :cond_73
    move-object v7, v0

    :goto_74
    if-eqz v7, :cond_ad

    if-eqz p0, :cond_ad

    .line 122
    invoke-virtual {v7, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 123
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-wide v3, -0x73635400000000L

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {p0, v2, v1, v3}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v7, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_ad

    return-object p0

    .line 111
    :cond_91
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "ge7 null"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_99
    .catchall {:try_start_1 .. :try_end_99} :catchall_99

    :catchall_99
    move-exception p0

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "buildAboutIcon fallback: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "AdvAboutSwap"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    :cond_ad
    invoke-static {v0}, Laurabuyfix/AdvAboutSwap;->advIconOr(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static getHomeSb6()Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 100
    :try_start_1
    const-class v1, Laurabuyfix/SettingsModPatch;

    const-string v2, "sHomeSb6"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 101
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 102
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_14

    if-eqz v1, :cond_14

    return-object v1

    :catchall_14
    :cond_14
    return-object v0
.end method
