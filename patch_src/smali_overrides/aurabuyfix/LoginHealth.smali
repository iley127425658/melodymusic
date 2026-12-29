.class public final Laurabuyfix/LoginHealth;
.super Ljava/lang/Object;
.source "LoginHealth.java"


# static fields
.field private static final PLATS:[Ljava/lang/String;

.field private static final SP_NAME:Ljava/lang/String; = "aura.login_health"

.field private static final sLastPopupMs:[J

.field private static final sLastSignalMs:[J

.field private static volatile sOpenDialogIdx:I

.field private static volatile sSamplingStarted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 26
    const-string v0, "kugou"

    const-string v1, "netease"

    const-string v2, "qq"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/LoginHealth;->PLATS:[Ljava/lang/String;

    const/4 v0, 0x3

    .line 27
    new-array v1, v0, [J

    sput-object v1, Laurabuyfix/LoginHealth;->sLastSignalMs:[J

    .line 28
    new-array v0, v0, [J

    sput-object v0, Laurabuyfix/LoginHealth;->sLastPopupMs:[J

    const/4 v0, 0x0

    .line 29
    sput-boolean v0, Laurabuyfix/LoginHealth;->sSamplingStarted:Z

    const/4 v0, -0x1

    .line 30
    sput v0, Laurabuyfix/LoginHealth;->sOpenDialogIdx:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 24
    invoke-static {}, Laurabuyfix/LoginHealth;->sampleAll()V

    return-void
.end method

.method static synthetic access$102(I)I
    .locals 0

    .line 24
    sput p0, Laurabuyfix/LoginHealth;->sOpenDialogIdx:I

    return p0
.end method

.method static synthetic access$200()Landroid/content/SharedPreferences;
    .locals 1

    .line 24
    invoke-static {}, Laurabuyfix/LoginHealth;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300()[Ljava/lang/String;
    .locals 1

    .line 24
    sget-object v0, Laurabuyfix/LoginHealth;->PLATS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 24
    invoke-static {}, Laurabuyfix/LoginHealth;->buildHealthText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static appendLog(ILjava/lang/String;)V
    .locals 7

    .line 234
    const-string v0, "  "

    const-string v1, "log"

    :try_start_0
    invoke-static {}, Laurabuyfix/LoginHealth;->sp()Landroid/content/SharedPreferences;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 236
    :cond_0
    const-string v3, ""

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 237
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "MM-dd HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 238
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Laurabuyfix/LoginHealth;->dispName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 239
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 241
    const-string p0, "\\n"

    invoke-virtual {v3, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 242
    array-length v0, p0

    const/4 v3, 0x1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_3

    aget-object v5, p0, v4

    .line 243
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    const/16 v6, 0x14

    if-lt v3, v6, :cond_2

    goto :goto_2

    .line 245
    :cond_2
    const-string v6, "\n"

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 248
    :cond_3
    :goto_2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static buildHealthText()Ljava/lang/String;
    .locals 13

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u4e09\u5e73\u53f0\u767b\u5f55\u5065\u5eb7\u72b6\u6001\uff1a\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 319
    invoke-static {}, Laurabuyfix/LoginHealth;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 320
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "MM-dd HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v3, 0x0

    move v4, v3

    .line 321
    :goto_0
    sget-object v5, Laurabuyfix/LoginHealth;->PLATS:[Ljava/lang/String;

    array-length v6, v5

    if-ge v4, v6, :cond_5

    .line 322
    aget-object v6, v5, v4

    invoke-static {v6}, Laurabuyfix/LoginHealth;->isLoggedInSafe(Ljava/lang/String;)Z

    move-result v6

    const-wide/16 v7, 0x0

    if-nez v1, :cond_0

    move-wide v9, v7

    goto :goto_1

    .line 323
    :cond_0
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "last_ok_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v10, v5, v4

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v9, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    :goto_1
    if-eqz v1, :cond_1

    .line 324
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "expired_"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v5, v5, v4

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    goto :goto_2

    :cond_1
    move v5, v3

    .line 325
    :goto_2
    const-string v11, "\n\u00b7 "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Laurabuyfix/LoginHealth;->dispName(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\uff1a"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_2

    .line 326
    const-string v5, "\u5f53\u524d\u5df2\u767b\u5f55"

    goto :goto_3

    :cond_2
    if-eqz v5, :cond_3

    const-string v5, "\u72b6\u6001\u5f02\u5e38"

    goto :goto_3

    :cond_3
    const-string v5, "\u672a\u767b\u5f55"

    :goto_3
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n  \u6700\u8fd1\u6709\u6548\u65f6\u95f4\uff1a"

    .line 327
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long v5, v9, v7

    if-lez v5, :cond_4

    .line 328
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_4
    const-string v5, "\u6682\u65e0\u8bb0\u5f55"

    :goto_4
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 330
    :cond_5
    const-string v2, ""

    if-nez v1, :cond_6

    goto :goto_5

    :cond_6
    const-string v3, "log"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 331
    :goto_5
    const-string v1, "\n\n\u5f02\u5e38\u8bb0\u5f55\uff08\u6700\u8fd1 20 \u6761\uff09\uff1a\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_7

    .line 332
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_8

    :cond_7
    const-string v2, "\u6682\u65e0\u5f02\u5e38\u8bb0\u5f55\uff08\u540e\u53f0\u6bcf 40 \u79d2\u91c7\u6837\u4e00\u6b21\u6709\u6548\u65f6\u95f4\uff0c\u4e0d\u4e0a\u4f20\u4efb\u4f55\u767b\u5f55\u4fe1\u606f\uff09"

    :cond_8
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static dispName(I)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    .line 42
    const-string p0, "QQ \u97f3\u4e50"

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string p0, "\u9177\u72d7\u6982\u5ff5\u7248"

    goto :goto_0

    :cond_1
    const-string p0, "\u7f51\u6613\u4e91\u97f3\u4e50"

    :goto_0
    return-object p0
.end method

.method private static handleSignal(ILjava/lang/String;)V
    .locals 11

    const-string v0, "dismiss_until_"

    const-string v1, "expired_"

    const-string v2, "last_ok_"

    const-string v3, "expired_"

    .line 117
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 118
    sget-object v6, Laurabuyfix/LoginHealth;->sLastSignalMs:[J

    monitor-enter v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 119
    :try_start_1
    aget-wide v7, v6, p0

    sub-long v7, v4, v7

    const-wide/16 v9, 0x1770

    cmp-long v7, v7, v9

    if-gez v7, :cond_0

    monitor-exit v6

    return-void

    .line 120
    :cond_0
    aput-wide v4, v6, p0

    .line 121
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    :try_start_2
    invoke-static {}, Laurabuyfix/LoginHealth;->sampleAll()V

    .line 124
    sget-object v6, Laurabuyfix/LoginHealth;->PLATS:[Ljava/lang/String;

    aget-object v7, v6, p0

    invoke-static {v7}, Laurabuyfix/LoginHealth;->isLoggedInSafe(Ljava/lang/String;)Z

    move-result v7

    .line 125
    invoke-static {}, Laurabuyfix/LoginHealth;->sp()Landroid/content/SharedPreferences;

    move-result-object v8

    if-eqz v7, :cond_2

    if-eqz v8, :cond_1

    .line 127
    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p0, v6, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p1, p0, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    return-void

    .line 130
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u00b7 \u672a\u68c0\u6d4b\u5230\u6709\u6548\u767b\u5f55\u6001"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/LoginHealth;->appendLog(ILjava/lang/String;)V

    if-eqz v8, :cond_3

    .line 131
    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v6, p0

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    const-wide/16 v9, 0x0

    if-nez v8, :cond_4

    move-wide v1, v9

    goto :goto_0

    .line 132
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v6, p0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v8, p1, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    :goto_0
    if-nez v8, :cond_5

    move-wide v6, v9

    goto :goto_1

    .line 133
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v0, v6, p0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v8, p1, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    :goto_1
    cmp-long p1, v1, v9

    if-gtz p1, :cond_6

    return-void

    :cond_6
    cmp-long p1, v4, v6

    if-ltz p1, :cond_9

    .line 136
    sget-object p1, Laurabuyfix/LoginHealth;->sLastPopupMs:[J

    aget-wide v0, p1, p0

    sub-long v0, v4, v0

    const-wide/32 v2, 0x15f90

    cmp-long v0, v0, v2

    if-gez v0, :cond_7

    goto :goto_2

    .line 137
    :cond_7
    aput-wide v4, p1, p0

    .line 138
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_8

    return-void

    .line 140
    :cond_8
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Laurabuyfix/LoginHealth$3;

    invoke-direct {v1, p1, p0}, Laurabuyfix/LoginHealth$3;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :cond_9
    :goto_2
    return-void

    :catchall_0
    move-exception p0

    .line 121
    :try_start_3
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :goto_3
    return-void
.end method

.method private static idxOf(Ljava/lang/String;)I
    .locals 1

    .line 35
    const-string v0, "qq"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 36
    :cond_0
    const-string v0, "kugou"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 37
    :cond_1
    const-string v0, "netease"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x2

    return p0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static isLoggedInSafe(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    .line 52
    :try_start_0
    const-string v1, "aurabuyfix.LoginGuard"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isLoggedIn"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 53
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 54
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method public static noteAuthRequiredKey(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 100
    :cond_0
    :try_start_0
    const-string v0, "qq"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "\u6b4c\u5355\u6570\u636e\u6821\u9a8c"

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    :try_start_1
    invoke-static {p0, v1}, Laurabuyfix/LoginHealth;->handleSignal(ILjava/lang/String;)V

    goto :goto_0

    .line 101
    :cond_1
    const-string v0, "netease"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "login_required"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 p0, 0x2

    invoke-static {p0, v1}, Laurabuyfix/LoginHealth;->handleSignal(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_3
    :goto_0
    return-void
.end method

.method public static onLoginRequiredText(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 109
    :cond_0
    :try_start_0
    const-string v0, "\u9177\u72d7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "kugou"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 110
    :cond_1
    const-string v0, "\u7f51\u6613"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "netease"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 111
    :cond_2
    const-string v0, "QQ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "qq"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_6

    :cond_3
    const-string p0, "QQ \u97f3\u4e50\u9875\u9762\u63d0\u793a\u767b\u5f55"

    const/4 v0, 0x0

    invoke-static {v0, p0}, Laurabuyfix/LoginHealth;->handleSignal(ILjava/lang/String;)V

    goto :goto_2

    .line 110
    :cond_4
    :goto_0
    const-string p0, "\u7f51\u6613\u4e91\u6b4c\u5355\u9875\u63d0\u793a\u767b\u5f55"

    const/4 v0, 0x2

    invoke-static {v0, p0}, Laurabuyfix/LoginHealth;->handleSignal(ILjava/lang/String;)V

    goto :goto_2

    .line 109
    :cond_5
    :goto_1
    const-string p0, "\u9177\u72d7\u6b4c\u5355\u9875\u63d0\u793a\u767b\u5f55"

    const/4 v0, 0x1

    invoke-static {v0, p0}, Laurabuyfix/LoginHealth;->handleSignal(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    :goto_2
    return-void
.end method

.method public static reloginDirect(Landroid/content/Context;I)V
    .locals 7

    if-eqz p0, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    .line 203
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object p0

    .line 204
    :cond_1
    sget-object v0, Laurabuyfix/LoginHealth;->PLATS:[Ljava/lang/String;

    if-ltz p1, :cond_3

    const/4 v1, 0x2

    if-le p1, v1, :cond_2

    goto :goto_1

    :cond_2
    move v1, p1

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v1, 0x0

    :goto_2
    aget-object v0, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v1, 0x0

    .line 205
    const-string v2, "aurabuyfix.LoginGuard"

    const/4 v3, 0x1

    if-ne p1, v3, :cond_4

    .line 207
    :try_start_1
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 208
    const-string v5, "showKugouDialog"

    const-class v6, Landroid/content/Context;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 209
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 210
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    :cond_4
    if-eq p1, v3, :cond_5

    .line 216
    :try_start_2
    const-string p1, "aurabuyfix.LoginRelayActivity"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 217
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 218
    const-string p1, "provider"

    invoke-virtual {v3, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 219
    invoke-virtual {v3, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 220
    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    .line 225
    :catchall_1
    :cond_5
    :try_start_3
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v0, "showPanel"

    const-class v2, Landroid/content/Context;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 226
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    .line 228
    :catchall_2
    const-string p0, "\u6253\u5f00\u767b\u5f55\u9875\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    invoke-static {p0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method private static sampleAll()V
    .locals 8

    .line 80
    :try_start_0
    invoke-static {}, Laurabuyfix/LoginHealth;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 82
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 83
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    .line 85
    :goto_0
    sget-object v6, Laurabuyfix/LoginHealth;->PLATS:[Ljava/lang/String;

    array-length v7, v6

    if-ge v4, v7, :cond_2

    .line 86
    aget-object v7, v6, v4

    invoke-static {v7}, Laurabuyfix/LoginHealth;->isLoggedInSafe(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 88
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "last_ok_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v6, v4

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 89
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "expired_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const/4 v5, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-eqz v5, :cond_3

    .line 93
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method public static showExpireDialog(Landroid/content/Context;IZ)V
    .locals 11

    const/4 v0, -0x1

    if-nez p2, :cond_0

    .line 150
    :try_start_0
    sget p2, Laurabuyfix/LoginHealth;->sOpenDialogIdx:I

    if-ne p2, p1, :cond_0

    return-void

    .line 152
    :cond_0
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 153
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Laurabuyfix/LoginHealth;->dispName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u767b\u5f55\u72b6\u6001\u5df2\u5931\u6548\u3002\n\n\u5728\u7ebf\u6b4c\u66f2\u4ecd\u53ef\u6b63\u5e38\u64ad\u653e\uff1b\u67e5\u770b\u6211\u7684\u6b4c\u5355\u3001\u6536\u85cf\u6216\u4e91\u7aef\u540c\u6b65\u524d\uff0c\u8bf7\u91cd\u65b0\u5b8c\u6210\u767b\u5f55\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0xd9ddc8

    invoke-static {p0, v2, v3, v4}, Laurabuyfix/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 157
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 160
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 161
    const-string v4, "\u91cd\u65b0\u767b\u5f55"

    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 162
    const-string v5, "\u77e5\u9053\u4e86"

    invoke-static {p0, v5}, Laurabuyfix/NativeUi;->pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v5

    const/high16 v6, 0x41a00000    # 20.0f

    .line 163
    invoke-static {p0, v6}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {p0, v7}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const v9, -0x191d10

    invoke-static {v0, v6, v8, v9}, Laurabuyfix/NativeUi;->boxBg(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v6, 0x0

    .line 164
    invoke-virtual {v4, v6, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 166
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v1, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x41800000    # 16.0f

    .line 167
    invoke-static {p0, v8}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v9, 0x40c00000    # 6.0f

    .line 168
    invoke-static {p0, v9}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 169
    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 171
    invoke-static {p0, v8}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 172
    invoke-static {p0, v9}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 173
    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    sput p1, Laurabuyfix/LoginHealth;->sOpenDialogIdx:I

    .line 177
    sget-object v1, Laurabuyfix/LoginHealth;->sLastPopupMs:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    aput-wide v6, v1, p1

    .line 178
    const-string v1, "\u767b\u5f55\u72b6\u6001\u63d0\u9192"

    new-instance v2, Laurabuyfix/LoginHealth$4;

    invoke-direct {v2}, Laurabuyfix/LoginHealth$4;-><init>()V

    invoke-static {p0, v1, p2, v3, v2}, Laurabuyfix/NativeUi;->showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object p2

    .line 181
    filled-new-array {p2}, [Landroid/app/Dialog;

    move-result-object p2

    .line 182
    new-instance v1, Laurabuyfix/LoginHealth$5;

    invoke-direct {v1, p2, p0, p1}, Laurabuyfix/LoginHealth$5;-><init>([Landroid/app/Dialog;Landroid/content/Context;I)V

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 188
    new-instance p0, Laurabuyfix/LoginHealth$6;

    invoke-direct {p0, p1, p2}, Laurabuyfix/LoginHealth$6;-><init>(I[Landroid/app/Dialog;)V

    invoke-virtual {v5, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 196
    :catchall_0
    sput v0, Laurabuyfix/LoginHealth;->sOpenDialogIdx:I

    :goto_0
    return-void
.end method

.method public static showHealthPanel()V
    .locals 1

    .line 253
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    .line 254
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    return-void

    .line 256
    :cond_1
    invoke-static {v0}, Laurabuyfix/LoginHealth;->showHealthPanel(Landroid/content/Context;)V

    return-void
.end method

.method public static showHealthPanel(Landroid/content/Context;)V
    .locals 14

    if-nez p0, :cond_0

    return-void

    .line 262
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/LoginHealth;->sampleAll()V

    .line 263
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 264
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 265
    invoke-static {}, Laurabuyfix/LoginHealth;->buildHealthText()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41580000    # 13.5f

    const v4, -0xd9ddc8

    invoke-static {p0, v2, v3, v4}, Laurabuyfix/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 266
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 269
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 270
    const-string v5, "\u4e09\u5e73\u53f0\u767b\u5f55\u72b6\u6001"

    invoke-static {p0, v5}, Laurabuyfix/NativeUi;->pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v5

    .line 271
    const-string v6, "\u6e05\u7a7a\u8bb0\u5f55"

    invoke-static {p0, v6}, Laurabuyfix/NativeUi;->pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    const/high16 v7, 0x41a00000    # 20.0f

    .line 272
    invoke-static {p0, v7}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {p0, v8}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v9

    const v10, -0x191d10

    const/4 v11, -0x1

    invoke-static {v11, v7, v9, v10}, Laurabuyfix/NativeUi;->boxBg(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 273
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v7, v4, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v10, 0x41600000    # 14.0f

    .line 274
    invoke-static {p0, v10}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {p0, v12}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 275
    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 277
    invoke-static {p0, v10}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-static {p0, v12}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 278
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    const-string v3, "\u6d4b\u8bd5\u767b\u5f55\u5931\u6548\u63d0\u9192\uff08QQ \u97f3\u4e50\uff09"

    invoke-static {p0, v3}, Laurabuyfix/NativeUi;->pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 282
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 284
    invoke-static {p0, v7}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 285
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    const-string v4, "\u767b\u5f55\u5065\u5eb7\u4e0e\u5f02\u5e38\u8bb0\u5f55"

    new-instance v7, Laurabuyfix/LoginHealth$7;

    invoke-direct {v7}, Laurabuyfix/LoginHealth$7;-><init>()V

    invoke-static {p0, v4, v0, v1, v7}, Laurabuyfix/NativeUi;->showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object v0

    .line 291
    filled-new-array {v0}, [Landroid/app/Dialog;

    move-result-object v0

    .line 292
    new-instance v1, Laurabuyfix/LoginHealth$8;

    invoke-direct {v1, p0}, Laurabuyfix/LoginHealth$8;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    new-instance v1, Laurabuyfix/LoginHealth$9;

    invoke-direct {v1, v2}, Laurabuyfix/LoginHealth$9;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 307
    new-instance v1, Laurabuyfix/LoginHealth$10;

    invoke-direct {v1, v0, p0}, Laurabuyfix/LoginHealth$10;-><init>([Landroid/app/Dialog;Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static sp()Landroid/content/SharedPreferences;
    .locals 3

    .line 46
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 47
    :cond_0
    const-string v1, "aura.login_health"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static startSampling()V
    .locals 8

    .line 59
    sget-boolean v0, Laurabuyfix/LoginHealth;->sSamplingStarted:Z

    if-eqz v0, :cond_0

    return-void

    .line 60
    :cond_0
    const-class v0, Laurabuyfix/LoginHealth;

    monitor-enter v0

    .line 61
    :try_start_0
    sget-boolean v1, Laurabuyfix/LoginHealth;->sSamplingStarted:Z

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 62
    sput-boolean v1, Laurabuyfix/LoginHealth;->sSamplingStarted:Z

    .line 63
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 65
    :try_start_1
    new-instance v0, Laurabuyfix/LoginHealth$1;

    invoke-direct {v0}, Laurabuyfix/LoginHealth$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    .line 72
    new-instance v2, Laurabuyfix/LoginHealth$2;

    invoke-direct {v2}, Laurabuyfix/LoginHealth$2;-><init>()V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x5

    const-wide/16 v5, 0x28

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    :catchall_1
    move-exception v1

    .line 63
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method
