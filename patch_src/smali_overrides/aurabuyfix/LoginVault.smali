.class public final Laurabuyfix/LoginVault;
.super Ljava/lang/Object;
.source "LoginVault.java"


# static fields
.field private static final VAULT_SP:Ljava/lang/String; = "aura.login_vault"

.field private static volatile sExec:Ljava/util/concurrent/ExecutorService;

.field private static volatile sUntilKg:J

.field private static volatile sUntilNe:J

.field private static volatile sUntilQq:J

.field private static volatile sVaultSpStatic:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 30
    const-wide/16 v0, 0x0

    sput-wide v0, Laurabuyfix/LoginVault;->sUntilNe:J

    .line 31
    sput-wide v0, Laurabuyfix/LoginVault;->sUntilQq:J

    .line 32
    sput-wide v0, Laurabuyfix/LoginVault;->sUntilKg:J

    .line 33
    const/4 v0, 0x0

    sput-object v0, Laurabuyfix/LoginVault;->sExec:Ljava/util/concurrent/ExecutorService;

    .line 102
    sput-object v0, Laurabuyfix/LoginVault;->sVaultSpStatic:Landroid/content/SharedPreferences;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-static {p0, p1}, Laurabuyfix/LoginVault;->doCapture(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static allowClear(Ljava/lang/String;)Z
    .locals 5

    .line 125
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p0}, Laurabuyfix/LoginVault;->getUntil(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p0, v1, v3

    if-gez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 126
    :catchall_0
    move-exception p0

    .line 127
    return v0
.end method

.method public static beginExplicit(Ljava/lang/String;)V
    .locals 4

    .line 69
    if-nez p0, :cond_0

    return-void

    .line 70
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x4e20

    add-long/2addr v0, v2

    .line 71
    const-string v2, "netease"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 72
    sput-wide v0, Laurabuyfix/LoginVault;->sUntilNe:J

    goto :goto_0

    .line 73
    :cond_1
    const-string v2, "qq"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 74
    sput-wide v0, Laurabuyfix/LoginVault;->sUntilQq:J

    goto :goto_0

    .line 75
    :cond_2
    const-string v2, "kugou"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 76
    sput-wide v0, Laurabuyfix/LoginVault;->sUntilKg:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 78
    :cond_3
    return-void

    .line 80
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 81
    return-void
.end method

.method public static beginExplicitOnApp(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 119
    invoke-static {p0}, Laurabuyfix/LoginVault;->rememberCtx(Ljava/lang/Object;)V

    .line 120
    invoke-static {p1}, Laurabuyfix/LoginVault;->beginExplicitTag(Ljava/lang/String;)V

    .line 121
    return-void
.end method

.method public static beginExplicitTag(Ljava/lang/String;)V
    .locals 7

    .line 86
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 87
    sget-object v2, Laurabuyfix/LoginVault;->sVaultSpStatic:Landroid/content/SharedPreferences;

    .line 88
    if-eqz v2, :cond_0

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 89
    :goto_0
    const-string v3, "netease"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    const-wide/16 v5, 0x4e20

    if-eqz v3, :cond_1

    .line 90
    add-long/2addr v0, v5

    sput-wide v0, Laurabuyfix/LoginVault;->sUntilNe:J

    .line 91
    if-eqz v2, :cond_3

    const-string p0, "ex_ne"

    invoke-interface {v2, p0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "ne_json"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 92
    :cond_1
    const-string v3, "qq"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 93
    add-long/2addr v0, v5

    sput-wide v0, Laurabuyfix/LoginVault;->sUntilQq:J

    .line 94
    if-eqz v2, :cond_3

    const-string p0, "ex_qq"

    invoke-interface {v2, p0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "qq_json"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 95
    :cond_2
    const-string v3, "kugou"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 96
    add-long/2addr v0, v5

    sput-wide v0, Laurabuyfix/LoginVault;->sUntilKg:J

    .line 97
    if-eqz v2, :cond_3

    const-string p0, "ex_kg"

    invoke-interface {v2, p0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "kg_cookie"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "kg_dfid"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 99
    :catchall_0
    move-exception p0

    :cond_3
    :goto_1
    nop

    .line 100
    return-void
.end method

.method public static captureAsync(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 287
    :try_start_0
    invoke-static {p0}, Laurabuyfix/LoginVault;->rememberCtx(Ljava/lang/Object;)V

    .line 288
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/content/Context;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 289
    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 290
    :cond_1
    invoke-static {}, Laurabuyfix/LoginVault;->exec()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Laurabuyfix/LoginVault$3;

    invoke-direct {v1, p0, p1}, Laurabuyfix/LoginVault$3;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 298
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 299
    return-void
.end method

.method public static captureNow(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 268
    :try_start_0
    invoke-static {p0}, Laurabuyfix/LoginVault;->rememberCtx(Ljava/lang/Object;)V

    .line 269
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/content/Context;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 270
    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 271
    :cond_1
    invoke-static {p0, p1}, Laurabuyfix/LoginVault;->doCapture(Landroid/content/Context;Ljava/lang/String;)V

    .line 272
    const-string v0, "kugou"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_2

    .line 273
    :try_start_1
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->onCookieChanged(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 274
    :goto_1
    :try_start_2
    invoke-static {}, Laurabuyfix/LoginVault;->exec()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Laurabuyfix/LoginVault$2;

    invoke-direct {v1, p0, p1}, Laurabuyfix/LoginVault$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 282
    :catchall_1
    move-exception p0

    :cond_2
    :goto_2
    nop

    .line 283
    return-void
.end method

.method private static cloud(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 54
    const-string v0, "aura.cloud"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static doCapture(Landroid/content/Context;Ljava/lang/String;)V
    .locals 13

    .line 303
    const-string v0, "qq"

    :try_start_0
    invoke-static {p0}, Laurabuyfix/LoginVault;->vault(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 304
    const-string v2, "kugou"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v5, ""

    if-eqz v2, :cond_6

    .line 305
    :try_start_1
    invoke-static {p0}, Laurabuyfix/LoginVault;->cloud(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 306
    const-string p1, "kugouCookie"

    invoke-interface {p0, p1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 307
    invoke-static {p1}, Laurabuyfix/KugouSessionKeeper;->hasRealKugouCookie(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v2, "kg_dfid"

    const-string v6, "kg_cookie"

    const-string v7, "ex_kg"

    if-eqz v0, :cond_4

    :try_start_2
    invoke-interface {v1, v7, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    .line 308
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v7, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 309
    const-string v1, "kugouNickname"

    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 310
    const-string v3, "kugouAvatar"

    invoke-interface {p0, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 311
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    const-string v4, "kg_nick"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 312
    :cond_0
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    const-string v1, "kg_avatar"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 313
    :cond_1
    const-string v1, "dfid"

    invoke-static {p1, v1}, Laurabuyfix/KugouSessionKeeper;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 314
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    const-string p1, "kugouDfid"

    invoke-interface {p0, p1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 315
    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_3

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 316
    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 317
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sget-wide v4, Laurabuyfix/LoginVault;->sUntilKg:J

    cmp-long p0, p0, v4

    if-gez p0, :cond_5

    .line 318
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v7, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 317
    :cond_5
    :goto_0
    nop

    .line 320
    :goto_1
    return-void

    .line 323
    :cond_6
    invoke-static {p0}, Laurabuyfix/LoginVault;->getPo3(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 324
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    const-string v6, "qqCookie"

    goto :goto_2

    :cond_7
    const-string v6, "cookie"

    .line 325
    :goto_2
    invoke-static {v2, v6}, Laurabuyfix/LoginVault;->po3Read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 326
    invoke-static {v2}, Laurabuyfix/LoginVault;->hasRealCookieJson(Ljava/lang/String;)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v7, "ex_qq"

    const-string v8, "ex_ne"

    const-string v9, "qq_json"

    const-string v10, "ne_json"

    if-eqz v6, :cond_b

    .line 327
    :try_start_3
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 328
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_3

    :cond_8
    move-object v9, v10

    :goto_3
    invoke-interface {v1, v9, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 329
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_4

    :cond_9
    move-object v7, v8

    :goto_4
    invoke-interface {v1, v7, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 330
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 331
    invoke-static {p0}, Laurabuyfix/LoginVault;->cloud(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "qqUin"

    invoke-interface {p0, p1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 332
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_a

    const-string p1, "qq_uin"

    invoke-interface {v1, p1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 334
    :cond_a
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 335
    goto :goto_8

    .line 336
    :cond_b
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 337
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v11, Laurabuyfix/LoginVault;->sUntilQq:J

    cmp-long p0, v5, v11

    if-gez p0, :cond_d

    move v4, v3

    goto :goto_5

    .line 338
    :cond_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v11, Laurabuyfix/LoginVault;->sUntilNe:J

    cmp-long p0, v5, v11

    if-gez p0, :cond_d

    move v4, v3

    .line 339
    :cond_d
    :goto_5
    if-eqz v4, :cond_10

    .line 340
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_6

    :cond_e
    move-object v9, v10

    :goto_6
    invoke-interface {p0, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 341
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_7

    :cond_f
    move-object v7, v8

    :goto_7
    invoke-interface {p0, v7, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_8

    .line 344
    :catchall_0
    move-exception p0

    :cond_10
    :goto_8
    nop

    .line 345
    return-void
.end method

.method private static declared-synchronized exec()Ljava/util/concurrent/ExecutorService;
    .locals 2

    const-class v0, Laurabuyfix/LoginVault;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Laurabuyfix/LoginVault;->sExec:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Laurabuyfix/LoginVault$1;

    invoke-direct {v1}, Laurabuyfix/LoginVault$1;-><init>()V

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Laurabuyfix/LoginVault;->sExec:Ljava/util/concurrent/ExecutorService;

    .line 46
    :cond_0
    sget-object v1, Laurabuyfix/LoginVault;->sExec:Ljava/util/concurrent/ExecutorService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 35
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static explicitKg()V
    .locals 1

    .line 65
    const-string v0, "kugou"

    invoke-static {v0}, Laurabuyfix/LoginVault;->beginExplicitTag(Ljava/lang/String;)V

    return-void
.end method

.method public static explicitNe()V
    .locals 1

    .line 63
    const-string v0, "netease"

    invoke-static {v0}, Laurabuyfix/LoginVault;->beginExplicitTag(Ljava/lang/String;)V

    return-void
.end method

.method public static explicitQq()V
    .locals 1

    .line 64
    const-string v0, "qq"

    invoke-static {v0}, Laurabuyfix/LoginVault;->beginExplicitTag(Ljava/lang/String;)V

    return-void
.end method

.method private static getPo3(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 132
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "w"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 133
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 134
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static getUntil(Ljava/lang/String;)J
    .locals 2

    .line 58
    const-string v0, "qq"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-wide v0, Laurabuyfix/LoginVault;->sUntilQq:J

    return-wide v0

    .line 59
    :cond_0
    const-string v0, "kugou"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-wide v0, Laurabuyfix/LoginVault;->sUntilKg:J

    return-wide v0

    .line 60
    :cond_1
    sget-wide v0, Laurabuyfix/LoginVault;->sUntilNe:J

    return-wide v0
.end method

.method private static hasRealCookieJson(Ljava/lang/String;)Z
    .locals 8

    .line 159
    const-string v0, ""

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 160
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 161
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    return v1

    .line 163
    :cond_1
    const/4 v2, 0x1

    :try_start_0
    const-string v4, "{"

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 164
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 165
    const-string v5, "legacyCookie"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 166
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lt v5, v3, :cond_2

    return v2

    .line 167
    :cond_2
    const-string v5, "accounts"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 168
    if-eqz v4, :cond_4

    .line 169
    move v5, v1

    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 170
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 171
    if-eqz v6, :cond_3

    .line 172
    const-string v7, "cookie"

    invoke-virtual {v6, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 173
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt v6, v3, :cond_3

    return v2

    .line 169
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 177
    :cond_4
    return v1

    .line 179
    :cond_5
    return v2

    .line 180
    :catchall_0
    move-exception v0

    .line 181
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x10

    if-lt v0, v3, :cond_6

    const/16 v0, 0x3d

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-lez p0, :cond_6

    move v1, v2

    :cond_6
    return v1
.end method

.method public static onAppCreate(Ljava/lang/Object;)V
    .locals 17

    .line 187
    move-object/from16 v1, p0

    const-string v2, "ex_kg"

    const-string v3, "kg_cookie"

    const-string v4, "kugouCookie"

    const-string v5, "qq_json"

    const-string v6, "qqCookie"

    const-string v0, "ne_json"

    const-string v7, "cookie"

    const-string v8, ""

    :try_start_0
    invoke-static/range {p0 .. p0}, Laurabuyfix/LoginVault;->rememberCtx(Ljava/lang/Object;)V

    .line 188
    instance-of v9, v1, Landroid/content/Context;

    if-nez v9, :cond_0

    return-void

    .line 189
    :cond_0
    move-object v9, v1

    check-cast v9, Landroid/content/Context;

    .line 190
    invoke-static {v9}, Laurabuyfix/LoginVault;->vault(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v10

    .line 191
    invoke-static/range {p0 .. p0}, Laurabuyfix/LoginVault;->getPo3(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 195
    :try_start_1
    invoke-static {v11, v7}, Laurabuyfix/LoginVault;->po3Read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 196
    invoke-interface {v10, v0, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 197
    invoke-static {v13}, Laurabuyfix/LoginVault;->hasRealCookieJson(Ljava/lang/String;)Z

    move-result v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v12, "ex_ne"

    if-eqz v15, :cond_2

    .line 198
    :try_start_2
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    const/4 v7, 0x0

    invoke-interface {v10, v12, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 199
    :cond_1
    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7, v0, v13}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v7, 0x0

    invoke-interface {v0, v12, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 201
    :cond_2
    invoke-static {v14}, Laurabuyfix/LoginVault;->hasRealCookieJson(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v13, 0x0

    invoke-interface {v10, v12, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 202
    invoke-static {v11, v7, v14}, Laurabuyfix/LoginVault;->po3Write(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 204
    :catchall_0
    move-exception v0

    :cond_3
    :goto_0
    nop

    .line 208
    :try_start_3
    invoke-static {v11, v6}, Laurabuyfix/LoginVault;->po3Read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 209
    invoke-interface {v10, v5, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 210
    invoke-static {v9}, Laurabuyfix/LoginVault;->cloud(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v12

    .line 211
    invoke-static {v0}, Laurabuyfix/LoginVault;->hasRealCookieJson(Ljava/lang/String;)Z

    move-result v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const-string v14, "qq_uin"

    const-string v15, "ex_qq"

    const-string v1, "qqUin"

    if-eqz v13, :cond_5

    .line 212
    :try_start_4
    invoke-interface {v12, v1, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 213
    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v5, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v5, 0x0

    invoke-interface {v0, v15, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 214
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_4

    invoke-interface {v0, v14, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 215
    :cond_4
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 216
    :cond_5
    invoke-static {v7}, Laurabuyfix/LoginVault;->hasRealCookieJson(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v5, 0x0

    invoke-interface {v10, v15, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_6

    .line 217
    invoke-static {v11, v6, v7}, Laurabuyfix/LoginVault;->po3Write(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    invoke-interface {v10, v14, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 219
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_7

    invoke-interface {v12, v1, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_7

    .line 220
    invoke-interface {v12}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    .line 216
    :cond_6
    :goto_1
    goto :goto_2

    .line 223
    :catchall_1
    move-exception v0

    :cond_7
    :goto_2
    nop

    .line 227
    :try_start_5
    invoke-static {v9}, Laurabuyfix/LoginVault;->cloud(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 228
    invoke-interface {v0, v4, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 229
    invoke-interface {v10, v3, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 230
    const/4 v6, 0x0

    invoke-interface {v10, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 231
    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->hasRealKugouCookie(Ljava/lang/String;)Z

    move-result v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    const-string v9, "kg_avatar"

    const-string v11, "kg_dfid"

    const-string v12, "dfid"

    const-string v13, "kg_nick"

    const-string v14, "kugouDfid"

    const-string v15, "kugouAvatar"

    move-object/from16 v16, v4

    const-string v4, "kugouNickname"

    if-eqz v6, :cond_c

    if-nez v7, :cond_c

    .line 232
    :try_start_6
    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const/4 v5, 0x0

    invoke-interface {v3, v2, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 233
    invoke-interface {v0, v4, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 234
    invoke-interface {v0, v15, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 235
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_8

    invoke-interface {v2, v13, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 236
    :cond_8
    if-eqz v4, :cond_9

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_9

    invoke-interface {v2, v9, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 237
    :cond_9
    invoke-static {v1, v12}, Laurabuyfix/KugouSessionKeeper;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 238
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_a

    invoke-interface {v0, v14, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 239
    :cond_a
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    invoke-interface {v2, v11, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 240
    :cond_b
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 241
    move-object/from16 v1, p0

    goto/16 :goto_5

    :cond_c
    if-nez v7, :cond_12

    invoke-static {v5}, Laurabuyfix/KugouSessionKeeper;->hasRealKugouCookie(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 242
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    move-object/from16 v2, v16

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 243
    invoke-interface {v0, v4, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_d

    .line 244
    invoke-interface {v10, v13, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 245
    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_d

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 247
    :cond_d
    invoke-interface {v0, v15, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    .line 248
    invoke-interface {v10, v9, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 249
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_e

    invoke-interface {v1, v15, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 251
    :cond_e
    invoke-interface {v10, v11, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 252
    invoke-static {v5, v12}, Laurabuyfix/KugouSessionKeeper;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 253
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_f

    invoke-interface {v1, v14, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 254
    :cond_f
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_10

    invoke-interface {v1, v14, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 255
    :cond_10
    :goto_3
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 257
    :try_start_7
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "L"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 258
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    if-ne v1, v2, :cond_11

    move-object/from16 v1, p0

    :try_start_8
    invoke-virtual {v0, v1, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_4

    .line 259
    :catchall_2
    move-exception v0

    goto :goto_4

    .line 258
    :cond_11
    move-object/from16 v1, p0

    goto :goto_4

    .line 259
    :catchall_3
    move-exception v0

    move-object/from16 v1, p0

    :goto_4
    goto :goto_5

    .line 241
    :cond_12
    move-object/from16 v1, p0

    goto :goto_5

    .line 261
    :catchall_4
    move-exception v0

    move-object/from16 v1, p0

    :goto_5
    nop

    .line 262
    :try_start_9
    invoke-static/range {p0 .. p0}, Laurabuyfix/KugouSessionKeeper;->onAppCreate(Ljava/lang/Object;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    goto :goto_6

    .line 263
    :catchall_6
    move-exception v0

    :goto_6
    nop

    .line 264
    return-void
.end method

.method private static po3Read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 139
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 140
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "d"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 141
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 142
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 143
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_1
    return-object v0

    .line 144
    :catchall_0
    move-exception p0

    .line 145
    return-object v0
.end method

.method private static po3Write(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 151
    if-eqz p0, :cond_1

    if-nez p2, :cond_0

    goto :goto_1

    .line 152
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "e"

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 153
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 154
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 155
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 156
    return-void

    .line 151
    :cond_1
    :goto_1
    return-void
.end method

.method private static rememberCtx(Ljava/lang/Object;)V
    .locals 3

    .line 106
    const-string v0, "aura.login_vault"

    const/4 v1, 0x0

    :try_start_0
    instance-of v2, p0, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 107
    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 108
    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    goto :goto_0

    .line 109
    :cond_0
    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    :goto_0
    sput-object v2, Laurabuyfix/LoginVault;->sVaultSpStatic:Landroid/content/SharedPreferences;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    :cond_1
    goto :goto_2

    .line 111
    :catchall_0
    move-exception v2

    .line 113
    :try_start_1
    instance-of v2, p0, Landroid/content/Context;

    if-eqz v2, :cond_2

    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Laurabuyfix/LoginVault;->sVaultSpStatic:Landroid/content/SharedPreferences;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 114
    :catchall_1
    move-exception p0

    :cond_2
    :goto_1
    nop

    .line 116
    :goto_2
    return-void
.end method

.method private static vault(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 50
    const-string v0, "aura.login_vault"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
