.class public final Laurabuyfix/SettingsCleanPatch;
.super Ljava/lang/Object;
.source "SettingsCleanPatch.java"


# static fields
.field private static final HIDE_IDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static inited:Z

.field private static mApplyOrig:Ljava/lang/reflect/Method;

.field private static mIndexOrig:Ljava/lang/reflect/Method;

.field private static mToFn3:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 12
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "ab_hub_dim"

    const-string v2, "seamlessAnimationEnabled"

    const-string v3, "seamless_animation_enabled"

    const-string v4, "seamless_dim_fix"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Laurabuyfix/SettingsCleanPatch;->HIDE_IDS:Ljava/util/Set;

    const/4 v0, 0x0

    .line 16
    sput-boolean v0, Laurabuyfix/SettingsCleanPatch;->inited:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 35
    invoke-static {}, Laurabuyfix/SettingsCleanPatch;->init()V

    const/4 v0, 0x0

    .line 37
    :try_start_4
    sget-object v1, Laurabuyfix/SettingsCleanPatch;->mApplyOrig:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_11

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_11

    move-object v0, p0

    .line 38
    :catchall_11
    :cond_11
    invoke-static {v0}, Laurabuyfix/SettingsCleanPatch;->filterResult(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static applyIndex(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 42
    invoke-static {}, Laurabuyfix/SettingsCleanPatch;->init()V

    const/4 v0, 0x0

    .line 44
    :try_start_4
    sget-object v1, Laurabuyfix/SettingsCleanPatch;->mIndexOrig:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_11

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_11

    move-object v0, p0

    .line 45
    :catchall_11
    :cond_11
    invoke-static {v0}, Laurabuyfix/SettingsCleanPatch;->filterResult(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static filterResult(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 50
    :try_start_0
    instance-of v0, p0, Ljava/util/List;

    if-nez v0, :cond_5

    return-object p0

    .line 51
    :cond_5
    move-object v0, p0

    check-cast v0, Ljava/util/List;

    .line 52
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 54
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_29

    .line 55
    invoke-static {v3}, Laurabuyfix/SettingsCleanPatch;->shouldHide(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    goto :goto_29

    .line 56
    :cond_25
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_29
    :goto_29
    if-eqz v3, :cond_12

    const/4 v2, 0x1

    goto :goto_12

    :cond_2d
    if-nez v2, :cond_30

    return-object p0

    .line 59
    :cond_30
    sget-object v0, Laurabuyfix/SettingsCleanPatch;->mToFn3:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_45

    .line 60
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_42
    .catchall {:try_start_0 .. :try_end_42} :catchall_45

    if-eqz v0, :cond_45

    return-object v0

    :catchall_45
    :cond_45
    return-object p0
.end method

.method private static init()V
    .registers 4

    .line 21
    sget-boolean v0, Laurabuyfix/SettingsCleanPatch;->inited:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 22
    sput-boolean v0, Laurabuyfix/SettingsCleanPatch;->inited:Z

    .line 24
    :try_start_8
    const-string v1, "aurabuyfix.SettingsDedup"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 25
    const-string v2, "applyOrig"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SettingsCleanPatch;->mApplyOrig:Ljava/lang/reflect/Method;

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 26
    const-string v2, "applyIndexOrig"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SettingsCleanPatch;->mIndexOrig:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_30

    .line 29
    :catchall_30
    :try_start_30
    const-string v1, "xx0"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "q"

    const-class v3, Ljava/util/List;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SettingsCleanPatch;->mToFn3:Ljava/lang/reflect/Method;

    .line 30
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_47
    .catchall {:try_start_30 .. :try_end_47} :catchall_47

    :catchall_47
    return-void
.end method

.method private static shouldHide(Ljava/lang/Object;)Z
    .registers 11

    const/4 v0, 0x0

    .line 70
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v5, v0

    move-object v4, v3

    :goto_d
    if-ge v5, v2, :cond_44

    aget-object v6, v1, v5

    .line 71
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    const-class v8, Ljava/lang/String;

    if-eq v7, v8, :cond_1a

    goto :goto_41

    .line 72
    :cond_1a
    invoke-virtual {v6, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 73
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_25

    check-cast v7, Ljava/lang/String;

    goto :goto_27

    :cond_25
    const-string v7, ""

    .line 74
    :goto_27
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "a"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_34

    move-object v3, v7

    .line 75
    :cond_34
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v8, "c"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_41

    move-object v4, v7

    :cond_41
    :goto_41
    add-int/lit8 v5, v5, 0x1

    goto :goto_d

    :cond_44
    const/4 p0, 0x1

    if-eqz v3, :cond_50

    .line 77
    sget-object v1, Laurabuyfix/SettingsCleanPatch;->HIDE_IDS:Ljava/util/Set;

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    return p0

    :cond_50
    if-eqz v4, :cond_6f

    .line 79
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 80
    const-string v2, "\u4e00\u955c\u5c55\u5f00"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6e

    const-string v2, "\u4e00\u955c\u538b\u6697\u5e73\u6ed1\u8fc7\u6e21"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6e

    const-string v2, "\u4e00\u955c\u538b\u6697\u5e73\u6ed1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_6c
    .catchall {:try_start_1 .. :try_end_6c} :catchall_6f

    if-eqz v1, :cond_6f

    :cond_6e
    return p0

    :catchall_6f
    :cond_6f
    return v0
.end method
