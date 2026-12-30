.class public final Laurabuyfix/KugouSessionKeeper;
.super Ljava/lang/Object;
.source "KugouSessionKeeper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/KugouSessionKeeper$WeakAppRef;
    }
.end annotation


# static fields
.field private static final LOOP_PERIOD_MS:J = 0xafc8L

.field private static final NODE_RETRY_COOLDOWN_MS:J = 0x3a98L

.field private static final VAULT_SP:Ljava/lang/String; = "aura.login_vault"

.field private static volatile sAppRef:Laurabuyfix/KugouSessionKeeper$WeakAppRef;

.field private static sExec:Ljava/util/concurrent/ExecutorService;

.field private static volatile sLastB4At:J

.field private static volatile sLastLoopGuardMs:J

.field private static volatile sLastNodeResetAt:J

.field private static volatile sLoopStarted:Z

.field private static volatile sNodeWarmed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 28
    const-wide/16 v0, 0x0

    sput-wide v0, Laurabuyfix/KugouSessionKeeper;->sLastNodeResetAt:J

    .line 29
    sput-wide v0, Laurabuyfix/KugouSessionKeeper;->sLastB4At:J

    .line 30
    sput-wide v0, Laurabuyfix/KugouSessionKeeper;->sLastLoopGuardMs:J

    .line 31
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/KugouSessionKeeper;->sLoopStarted:Z

    .line 32
    sput-boolean v0, Laurabuyfix/KugouSessionKeeper;->sNodeWarmed:Z

    .line 33
    new-instance v0, Laurabuyfix/KugouSessionKeeper$WeakAppRef;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Laurabuyfix/KugouSessionKeeper$WeakAppRef;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/KugouSessionKeeper;->sAppRef:Laurabuyfix/KugouSessionKeeper$WeakAppRef;

    .line 44
    new-instance v0, Laurabuyfix/KugouSessionKeeper$1;

    invoke-direct {v0}, Laurabuyfix/KugouSessionKeeper$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Laurabuyfix/KugouSessionKeeper;->sExec:Ljava/util/concurrent/ExecutorService;

    .line 51
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Z)V
    .locals 0

    .line 23
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->guardTick(Z)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;)Landroid/content/Context;
    .locals 0

    .line 23
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->appCtx(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000()J
    .locals 2

    .line 23
    sget-wide v0, Laurabuyfix/KugouSessionKeeper;->sLastB4At:J

    return-wide v0
.end method

.method static synthetic access$1002(J)J
    .locals 0

    .line 23
    sput-wide p0, Laurabuyfix/KugouSessionKeeper;->sLastB4At:J

    return-wide p0
.end method

.method static synthetic access$200(Landroid/content/Context;)Z
    .locals 0

    .line 23
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->isExplicitLogout(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 0

    .line 23
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->cloud(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-static {p0, p1, p2}, Laurabuyfix/KugouSessionKeeper;->alignDfid(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Z)V
    .locals 0

    .line 23
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->ensureUiLoginState(Z)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/Object;
    .locals 1

    .line 23
    invoke-static {}, Laurabuyfix/KugouSessionKeeper;->modelInstance()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-static {p0, p1}, Laurabuyfix/KugouSessionKeeper;->setFlowValue(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$800(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 23
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->getFlowValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Ljava/lang/String;)Ljava/util/Map;
    .locals 0

    .line 23
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->parseCookiePairs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static alignDfid(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 7

    .line 252
    const-string v0, ""

    const-string v1, "kugouDfid"

    :try_start_0
    const-string v2, "dfid"

    invoke-static {p2, v2}, Laurabuyfix/KugouSessionKeeper;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 253
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 254
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->getKgApi(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    .line 255
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "f"

    invoke-static {v3, v4}, Laurabuyfix/KugouSessionKeeper;->fieldByName(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 256
    :goto_0
    nop

    .line 257
    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    const-class v6, Ljava/lang/String;

    if-ne v5, v6, :cond_1

    .line 258
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 259
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 260
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_1

    move-object v0, v5

    check-cast v0, Ljava/lang/String;

    .line 262
    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    goto :goto_1

    .line 263
    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_3

    move-object p2, v2

    goto :goto_1

    :cond_3
    move-object p2, v0

    .line 264
    :goto_1
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_5

    .line 265
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 266
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 268
    :cond_4
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p1

    const-class v1, Ljava/lang/String;

    if-ne p1, v1, :cond_5

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 269
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 270
    invoke-virtual {v3, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 273
    :catchall_0
    move-exception p0

    :cond_5
    :goto_2
    nop

    .line 274
    return-void
.end method

.method private static appCtx(Ljava/lang/Object;)Landroid/content/Context;
    .locals 4

    .line 56
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/content/Context;

    return-object p0

    .line 57
    :cond_0
    sget-object p0, Laurabuyfix/KugouSessionKeeper;->sAppRef:Laurabuyfix/KugouSessionKeeper$WeakAppRef;

    invoke-virtual {p0}, Laurabuyfix/KugouSessionKeeper$WeakAppRef;->get()Ljava/lang/Object;

    move-result-object p0

    .line 58
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/content/Context;

    return-object p0

    .line 60
    :cond_1
    const/4 p0, 0x0

    :try_start_0
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentApplication"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 61
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_2

    check-cast v0, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 62
    :catchall_0
    move-exception v0

    :cond_2
    nop

    .line 63
    return-object p0
.end method

.method private static cloud(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 71
    const-string v0, "aura.cloud"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 126
    const-string v0, ""

    :try_start_0
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->parseCookiePairs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method private static ensureUiLoginState(Z)V
    .locals 3

    .line 298
    const/4 v0, 0x0

    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->appCtx(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v0

    .line 299
    if-nez v0, :cond_0

    return-void

    .line 300
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Laurabuyfix/KugouSessionKeeper$5;

    invoke-direct {v2, v0, p0}, Laurabuyfix/KugouSessionKeeper$5;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 356
    return-void
.end method

.method private static fieldByName(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 292
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    .line 293
    :try_start_1
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    move-exception p0

    .line 294
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getFlowValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 376
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 377
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getValue"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 378
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 379
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 380
    :catchall_0
    move-exception p0

    return-object v0
.end method

.method private static getKgApi(Landroid/content/Context;)Ljava/lang/Object;
    .locals 6

    .line 278
    const-string v0, "vb3"

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 280
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "n"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 281
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 282
    if-eqz v2, :cond_1

    return-object v2

    .line 283
    :catchall_0
    move-exception v2

    :cond_1
    nop

    .line 284
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v3, v2

    :goto_0
    if-ge v1, v3, :cond_3

    aget-object v4, v2, v1

    .line 285
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    .line 284
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 287
    :catchall_1
    move-exception p0

    :cond_3
    nop

    .line 288
    const/4 p0, 0x0

    return-object p0
.end method

.method private static guardTick(Z)V
    .locals 11

    .line 197
    const/4 v0, 0x0

    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->appCtx(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v0

    .line 198
    if-eqz v0, :cond_a

    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->isExplicitLogout(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 199
    :cond_0
    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->cloud(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 200
    const-string v2, "kugouCookie"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 201
    invoke-static {v4}, Laurabuyfix/KugouSessionKeeper;->hasRealKugouCookie(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_4

    .line 204
    :try_start_0
    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->vault(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 205
    const-string v5, "kg_cookie"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 206
    const-string v7, "ex_kg"

    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_3

    invoke-static {v5}, Laurabuyfix/KugouSessionKeeper;->hasRealKugouCookie(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 207
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 208
    const-string v7, "dfid="

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v3, "dfid"

    invoke-static {v5, v3}, Laurabuyfix/KugouSessionKeeper;->cookieValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    const-string v7, "kg_dfid"

    invoke-interface {v4, v7, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 209
    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2

    const-string v4, "kugouDfid"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 210
    :cond_2
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 211
    invoke-static {v0, v5}, Laurabuyfix/KugouSessionKeeper;->setAppCookieField(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 212
    nop

    .line 213
    nop

    .line 218
    move-object v4, v5

    goto :goto_1

    .line 214
    :cond_3
    return-void

    .line 216
    :catchall_0
    move-exception p0

    .line 217
    return-void

    .line 220
    :cond_4
    :goto_1
    invoke-static {v0, v4}, Laurabuyfix/KugouSessionKeeper;->setAppCookieField(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 222
    sget-wide v7, Laurabuyfix/KugouSessionKeeper;->sLastLoopGuardMs:J

    sub-long v7, v2, v7

    const-wide/16 v9, 0x1388

    cmp-long v5, v7, v9

    if-gez v5, :cond_5

    if-nez p0, :cond_5

    return-void

    .line 223
    :cond_5
    sput-wide v2, Laurabuyfix/KugouSessionKeeper;->sLastLoopGuardMs:J

    .line 224
    if-nez p0, :cond_6

    const-wide/16 v7, 0x2

    rem-long/2addr v2, v7

    const-wide/16 v7, 0x0

    cmp-long p0, v2, v7

    if-nez p0, :cond_7

    :cond_6
    invoke-static {v0, v1, v4}, Laurabuyfix/KugouSessionKeeper;->alignDfid(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 226
    :cond_7
    sget-boolean p0, Laurabuyfix/KugouSessionKeeper;->sNodeWarmed:Z

    if-nez p0, :cond_9

    .line 227
    const/4 p0, 0x1

    sput-boolean p0, Laurabuyfix/KugouSessionKeeper;->sNodeWarmed:Z

    .line 229
    :try_start_1
    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->getKgApi(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    .line 230
    if-eqz p0, :cond_8

    .line 231
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "l"

    new-array v2, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 232
    new-array v1, v6, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 234
    :catchall_1
    move-exception p0

    :cond_8
    :goto_2
    nop

    .line 236
    :cond_9
    invoke-static {v6}, Laurabuyfix/KugouSessionKeeper;->ensureUiLoginState(Z)V

    .line 237
    return-void

    .line 198
    :cond_a
    :goto_3
    return-void
.end method

.method public static hasRealKugouCookie(Ljava/lang/String;)Z
    .locals 6

    .line 111
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 112
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 113
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_1

    return v0

    .line 114
    :cond_1
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->parseCookiePairs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 115
    const-string v1, "token"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->okToken(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    const-string v3, "userid"

    if-eqz v1, :cond_2

    :try_start_1
    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->okUid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    .line 116
    :cond_2
    const-string v1, "Kugoo"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 117
    const-string v4, "KugooID"

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 118
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v5, 0x8

    if-lt v1, v5, :cond_4

    invoke-static {v4}, Laurabuyfix/KugouSessionKeeper;->okUid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->okUid(Ljava/lang/String;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_4

    :cond_3
    return v2

    .line 119
    :cond_4
    return v0

    .line 120
    :catchall_0
    move-exception p0

    .line 121
    return v0
.end method

.method private static isExplicitLogout(Landroid/content/Context;)Z
    .locals 2

    .line 76
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 77
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->vault(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "ex_kg"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    return v1

    .line 78
    :cond_1
    const-string p0, "kugou"

    invoke-static {p0}, Laurabuyfix/LoginVault;->allowClear(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    return v1

    .line 79
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 80
    return v0
.end method

.method private static modelInstance()Ljava/lang/Object;
    .locals 5

    .line 360
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "aurabuyfix.PlayerMode"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 361
    const-string v2, "vm"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 362
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 363
    :catchall_0
    move-exception v1

    .line 364
    return-object v0
.end method

.method private static okToken(Ljava/lang/String;)Z
    .locals 2

    .line 99
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    const-string v0, "null"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "undefined"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static okUid(Ljava/lang/String;)Z
    .locals 2

    .line 103
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 104
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 105
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    const-string v1, "0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "-1"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "null"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public static onAppCreate(Ljava/lang/Object;)V
    .locals 1

    .line 147
    if-eqz p0, :cond_0

    :try_start_0
    new-instance v0, Laurabuyfix/KugouSessionKeeper$WeakAppRef;

    invoke-direct {v0, p0}, Laurabuyfix/KugouSessionKeeper$WeakAppRef;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/KugouSessionKeeper;->sAppRef:Laurabuyfix/KugouSessionKeeper$WeakAppRef;

    .line 148
    :cond_0
    invoke-static {p0}, Laurabuyfix/KugouSessionKeeper;->appCtx(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p0

    .line 149
    if-eqz p0, :cond_1

    .line 150
    sget-object p0, Laurabuyfix/KugouSessionKeeper;->sExec:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Laurabuyfix/KugouSessionKeeper$2;

    invoke-direct {v0}, Laurabuyfix/KugouSessionKeeper$2;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 157
    :cond_1
    invoke-static {}, Laurabuyfix/KugouSessionKeeper;->startLoopIfNeeded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 158
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 159
    return-void
.end method

.method public static onCookieChanged(Ljava/lang/Object;)V
    .locals 2

    .line 163
    if-eqz p0, :cond_0

    :try_start_0
    new-instance v0, Laurabuyfix/KugouSessionKeeper$WeakAppRef;

    invoke-direct {v0, p0}, Laurabuyfix/KugouSessionKeeper$WeakAppRef;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/KugouSessionKeeper;->sAppRef:Laurabuyfix/KugouSessionKeeper$WeakAppRef;

    .line 164
    :cond_0
    sget-object v0, Laurabuyfix/KugouSessionKeeper;->sExec:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/KugouSessionKeeper$3;

    invoke-direct {v1, p0}, Laurabuyfix/KugouSessionKeeper$3;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 176
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 177
    return-void
.end method

.method public static onServerStartCheck(Ljava/lang/Object;)V
    .locals 7

    .line 132
    if-nez p0, :cond_0

    return-void

    .line 133
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "e"

    invoke-static {v0, v1}, Laurabuyfix/KugouSessionKeeper;->fieldByName(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 134
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 135
    :cond_1
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 136
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    .line 137
    if-nez v1, :cond_2

    return-void

    .line 138
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 139
    sget-wide v3, Laurabuyfix/KugouSessionKeeper;->sLastNodeResetAt:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x3a98

    cmp-long v3, v3, v5

    if-gez v3, :cond_3

    return-void

    .line 140
    :cond_3
    sput-wide v1, Laurabuyfix/KugouSessionKeeper;->sLastNodeResetAt:J

    .line 141
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 134
    :cond_4
    :goto_0
    return-void

    .line 142
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 143
    return-void
.end method

.method private static parseCookiePairs(Ljava/lang/String;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 85
    if-nez p0, :cond_0

    return-object v0

    .line 86
    :cond_0
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 87
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p0, v3

    .line 88
    if-nez v4, :cond_1

    goto :goto_1

    .line 89
    :cond_1
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 90
    if-gtz v5, :cond_2

    goto :goto_1

    .line 91
    :cond_2
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 92
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 93
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 95
    :cond_4
    return-object v0
.end method

.method private static setAppCookieField(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3

    .line 241
    if-eqz p1, :cond_3

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 242
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "L"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 243
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/lang/String;

    if-ne v1, v2, :cond_2

    .line 244
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 245
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 247
    :catchall_0
    move-exception p0

    :cond_2
    :goto_0
    nop

    .line 248
    return-void

    .line 241
    :cond_3
    :goto_1
    return-void
.end method

.method private static setFlowValue(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 368
    if-nez p0, :cond_0

    return-void

    .line 369
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setValue"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 370
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 371
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    return-void
.end method

.method private static startLoopIfNeeded()V
    .locals 4

    .line 180
    const-class v0, Laurabuyfix/KugouSessionKeeper;

    monitor-enter v0

    .line 181
    :try_start_0
    sget-boolean v1, Laurabuyfix/KugouSessionKeeper;->sLoopStarted:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 182
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Laurabuyfix/KugouSessionKeeper;->sLoopStarted:Z

    .line 183
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Laurabuyfix/KugouSessionKeeper$4;

    invoke-direct {v2}, Laurabuyfix/KugouSessionKeeper$4;-><init>()V

    const-string v3, "kg-session-loop"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 192
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 193
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 194
    return-void

    .line 183
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static vault(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 67
    const-string v0, "aura.login_vault"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
