.class public final Laurabuyfix/SingUiFix;
.super Ljava/lang/Object;
.source "SingUiFix.java"


# static fields
.field private static final K_SING:Ljava/lang/String; = "sing_in_more"

.field private static final K_TRANS:Ljava/lang/String; = "trans_in_more"

.field private static final PREFS:Ljava/lang/String; = "aura_sing_split_ui"

.field private static final TAG:Ljava/lang/String; = "AuraSingUI"

.field private static volatile appCtx:Landroid/content/Context; = null

.field private static volatile mMkState:Ljava/lang/reflect/Method; = null

.field private static volatile mStateGetValue:Ljava/lang/reflect/Method; = null

.field private static volatile mStateSetValue:Ljava/lang/reflect/Method; = null

.field private static volatile sCopyMethod:Ljava/lang/reflect/Method; = null

.field private static volatile sLastXx0LogMs:J = 0x0L

.field private static volatile sLastXx0Sig:Ljava/lang/String; = ""

.field private static volatile sSingState:Ljava/lang/Object;

.field private static volatile sTransState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ctx()Landroid/content/Context;
    .locals 5

    .line 34
    sget-object v0, Laurabuyfix/SingUiFix;->appCtx:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-object v0

    .line 37
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 38
    sput-object v0, Laurabuyfix/SingUiFix;->appCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_1
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    .line 41
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 42
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 43
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_2

    .line 44
    check-cast v1, Landroid/content/Context;

    sput-object v1, Laurabuyfix/SingUiFix;->appCtx:Landroid/content/Context;

    .line 45
    sget-object v0, Laurabuyfix/SingUiFix;->appCtx:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    return-object v0
.end method

.method private static declared-synchronized ensureState(Z)Ljava/lang/Object;
    .locals 11

    const-string v0, "created MutableState "

    const-string v1, "ensureState err: "

    const-class v2, Laurabuyfix/SingUiFix;

    monitor-enter v2

    if-eqz p0, :cond_0

    .line 57
    :try_start_0
    sget-object v3, Laurabuyfix/SingUiFix;->sTransState:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    sget-object v3, Laurabuyfix/SingUiFix;->sSingState:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    if-eqz v3, :cond_1

    .line 58
    monitor-exit v2

    return-object v3

    :cond_1
    const/4 v3, 0x0

    .line 60
    :try_start_1
    invoke-static {}, Laurabuyfix/SingUiFix;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_3

    if-eqz p0, :cond_2

    const-string v7, "trans_in_more"

    goto :goto_1

    :cond_2
    const-string v7, "sing_in_more"

    .line 61
    :goto_1
    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_3

    move v4, v5

    goto :goto_2

    :cond_3
    move v4, v6

    :goto_2
    const-string v7, "xl2"

    .line 62
    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 63
    sget-object v8, Laurabuyfix/SingUiFix;->mMkState:Ljava/lang/reflect/Method;

    if-nez v8, :cond_4

    const-string v8, "Z"

    new-array v9, v5, [Ljava/lang/Class;

    const-class v10, Ljava/lang/Object;

    aput-object v10, v9, v6

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    sput-object v7, Laurabuyfix/SingUiFix;->mMkState:Ljava/lang/reflect/Method;

    .line 64
    :cond_4
    sget-object v7, Laurabuyfix/SingUiFix;->mMkState:Ljava/lang/reflect/Method;

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    aput-object v8, v5, v6

    invoke-virtual {v7, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz p0, :cond_5

    .line 65
    sput-object v5, Laurabuyfix/SingUiFix;->sTransState:Ljava/lang/Object;

    goto :goto_3

    :cond_5
    sput-object v5, Laurabuyfix/SingUiFix;->sSingState:Ljava/lang/Object;

    :goto_3
    const-string v6, "AuraSingUI"

    .line 66
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_6

    const-string p0, "trans"

    goto :goto_4

    :cond_6
    const-string p0, "sing"

    :goto_4
    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " init="

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 67
    monitor-exit v2

    return-object v5

    :catchall_0
    move-exception p0

    :try_start_2
    const-string v0, "AuraSingUI"

    .line 69
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 70
    monitor-exit v2

    return-object v3

    :catchall_1
    move-exception p0

    monitor-exit v2

    throw p0
.end method

.method public static flipD0ForCopy(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 148
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 149
    sget-object v2, Laurabuyfix/SingUiFix;->sCopyMethod:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 150
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v4

    if-eq v4, v1, :cond_5

    .line 151
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v6, v3

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    const-string v8, "a"

    .line 152
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v8

    invoke-static {v8}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 153
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v8

    if-ne v8, v1, :cond_2

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    const/16 v9, 0x3f

    if-ne v8, v9, :cond_2

    move-object v2, v7

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-nez v2, :cond_4

    return-object p0

    .line 159
    :cond_4
    sput-object v2, Laurabuyfix/SingUiFix;->sCopyMethod:Ljava/lang/reflect/Method;

    :cond_5
    const-string v4, "d0"

    .line 161
    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 162
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    .line 163
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    .line 164
    array-length v5, v4

    new-array v5, v5, [Ljava/lang/Object;

    .line 165
    aput-object p0, v5, v3

    const/4 v6, 0x1

    move v7, v6

    .line 166
    :goto_2
    array-length v8, v4

    add-int/lit8 v8, v8, -0x2

    if-ge v7, v8, :cond_a

    .line 167
    aget-object v8, v4, v7

    .line 168
    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_6

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v8, v5, v7

    goto :goto_3

    .line 169
    :cond_6
    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v7

    goto :goto_3

    .line 170
    :cond_7
    sget-object v9, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_8

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v5, v7

    goto :goto_3

    .line 171
    :cond_8
    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_9

    const-wide/16 v8, 0x0

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    aput-object v8, v5, v7

    goto :goto_3

    .line 172
    :cond_9
    aput-object v0, v5, v7

    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 174
    :cond_a
    array-length v7, v4

    add-int/lit8 v7, v7, -0x2

    const/4 v8, -0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v7

    .line 175
    array-length v4, v4

    sub-int/2addr v4, v6

    const v7, -0x800001

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v4

    if-nez v1, :cond_b

    move v3, v6

    .line 176
    :cond_b
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v3, 0x37

    aput-object v1, v5, v3

    .line 177
    invoke-virtual {v2, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method public static isSingInMore()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static isTransInMore()Z
    .locals 1

    const/4 v0, 0x1

    .line 100
    :try_start_0
    invoke-static {v0}, Laurabuyfix/SingUiFix;->readState(Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method public static logXx0(FFFF)V
    .locals 10

    const-string v0, ", "

    const-string v1, ","

    const-string v2, "xx0.d floats: "

    .line 130
    :try_start_0
    invoke-static {}, Laurabuyfix/SingUiFix;->isSingInMore()Z

    move-result v3

    .line 131
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 132
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 133
    sget-object v6, Laurabuyfix/SingUiFix;->sLastXx0Sig:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    sget-wide v6, Laurabuyfix/SingUiFix;->sLastXx0LogMs:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0xbb8

    cmp-long v6, v6, v8

    if-lez v6, :cond_1

    .line 134
    :cond_0
    sput-object v1, Laurabuyfix/SingUiFix;->sLastXx0Sig:Ljava/lang/String;

    .line 135
    sput-wide v4, Laurabuyfix/SingUiFix;->sLastXx0LogMs:J

    const-string v1, "AuraSingUI"

    .line 136
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " singInMore="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static onToggle(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 7

    const-string v0, "toggle which="

    const/4 v1, 0x2

    if-eq p0, v1, :cond_7

    const/4 v1, 0x3

    if-ne p0, v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 p2, 0x5

    if-ne p0, p2, :cond_1

    .line 109
    invoke-static {p1}, Laurabuyfix/AudioViz;->onToggle(Ljava/lang/Object;)V

    return-void

    :cond_1
    const/4 p2, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_2

    move v2, v1

    goto :goto_0

    :cond_2
    move v2, p2

    :goto_0
    const-string v3, "AuraSingUI"

    if-eqz v2, :cond_3

    :try_start_0
    const-string v4, "trans_in_more"

    goto :goto_1

    :cond_3
    const-string v4, "sing_in_more"

    .line 113
    :goto_1
    invoke-static {v2}, Laurabuyfix/SingUiFix;->readState(Z)Z

    move-result v5

    .line 114
    instance-of v6, p1, Ljava/lang/Boolean;

    if-eqz v6, :cond_4

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    goto :goto_2

    :cond_4
    if-nez v5, :cond_5

    move p2, v1

    .line 115
    :cond_5
    :goto_2
    invoke-static {}, Laurabuyfix/SingUiFix;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 116
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v4, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 118
    :cond_6
    invoke-static {v2, p2}, Laurabuyfix/SingUiFix;->writeState(ZZ)V

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " next="

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " stateNow="

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Laurabuyfix/SingUiFix;->readState(Z)Z

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 121
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onToggle err: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void

    .line 108
    :cond_7
    :goto_4
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraToggles;->onToggle(ILjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 52
    invoke-static {}, Laurabuyfix/SingUiFix;->ctx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "aura_sing_split_ui"

    const/4 v2, 0x0

    .line 53
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static readState(Z)Z
    .locals 5

    .line 75
    invoke-static {p0}, Laurabuyfix/SingUiFix;->ensureState(Z)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 78
    :try_start_0
    sget-object v2, Laurabuyfix/SingUiFix;->mStateGetValue:Ljava/lang/reflect/Method;

    if-nez v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getValue"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SingUiFix;->mStateGetValue:Ljava/lang/reflect/Method;

    .line 79
    :cond_0
    sget-object v2, Laurabuyfix/SingUiFix;->mStateGetValue:Ljava/lang/reflect/Method;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 80
    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 83
    :catchall_0
    :cond_1
    invoke-static {}, Laurabuyfix/SingUiFix;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_3

    if-eqz p0, :cond_2

    const-string p0, "trans_in_more"

    goto :goto_0

    :cond_2
    const-string p0, "sing_in_more"

    .line 84
    :goto_0
    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public static triggerRecompose(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method private static writeState(ZZ)V
    .locals 6

    .line 88
    invoke-static {p0}, Laurabuyfix/SingUiFix;->ensureState(Z)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 91
    :try_start_0
    sget-object v0, Laurabuyfix/SingUiFix;->mStateSetValue:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "setValue"

    new-array v4, v2, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    aput-object v5, v4, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/SingUiFix;->mStateSetValue:Ljava/lang/reflect/Method;

    .line 92
    :cond_0
    sget-object v0, Laurabuyfix/SingUiFix;->mStateSetValue:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 94
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "writeState err: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AuraSingUI"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
