.class public final Laurabuyfix/GhUpdater;
.super Ljava/lang/Object;
.source "GhUpdater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/GhUpdater$Info;,
        Laurabuyfix/GhUpdater$CheckCallback;,
        Laurabuyfix/GhUpdater$NoReleaseException;,
        Laurabuyfix/GhUpdater$Progress;
    }
.end annotation


# static fields
.field private static final API:Ljava/lang/String; = "https://api.github.com"

.field private static final NOTES_TOKEN:Ljava/lang/String; = "auramod://github_release_notes"

.field private static final NUM_CORE:Ljava/util/regex/Pattern;

.field public static final OWNER:Ljava/lang/String; = "iley127425658"

.field private static final VER_PATTERN:Ljava/util/regex/Pattern;

.field private static volatile sAppCtx:Landroid/content/Context; = null

.field private static volatile sLastNotes:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 341
    const-string v0, "[Vv]\\d+(?:\\.\\d+)+(?:-[A-Za-z0-9]+)*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/GhUpdater;->VER_PATTERN:Ljava/util/regex/Pattern;

    .line 342
    const-string v0, "(\\d+(?:\\.\\d+)+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/GhUpdater;->NUM_CORE:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;J)Laurabuyfix/GhUpdater$Info;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/GhUpdater;->fetchLatest(Landroid/content/Context;Ljava/lang/String;J)Laurabuyfix/GhUpdater$Info;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$102(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 38
    sput-object p0, Laurabuyfix/GhUpdater;->sLastNotes:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;)I
    .locals 0

    .line 38
    invoke-static {p0}, Laurabuyfix/GhUpdater;->priority(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static addBullet(Ljava/util/List;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 483
    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 484
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x9

    if-ge v0, v1, :cond_1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public static appContext()Landroid/content/Context;
    .locals 3

    .line 78
    sget-object v0, Laurabuyfix/GhUpdater;->sAppCtx:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 81
    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 82
    const-string v2, "currentApplication"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 83
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 84
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 85
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 86
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Laurabuyfix/GhUpdater;->sAppCtx:Landroid/content/Context;

    .line 87
    sget-object v0, Laurabuyfix/GhUpdater;->sAppCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-object v0
.end method

.method public static cachedNotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    .line 121
    const-string v0, "auramod://github_release_notes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 122
    sget-object p0, Laurabuyfix/GhUpdater;->sLastNotes:Ljava/lang/String;

    if-nez p0, :cond_0

    .line 123
    const-string p0, ""

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static checkAsync(Landroid/content/Context;Laurabuyfix/GhUpdater$CheckCallback;)V
    .locals 9

    .line 133
    invoke-static {p0}, Laurabuyfix/GhUpdater;->initContext(Landroid/content/Context;)V

    .line 134
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 135
    invoke-static {p0}, Laurabuyfix/AppVer;->currentVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 136
    invoke-static {p0}, Laurabuyfix/AppVer;->currentVersionCode(Landroid/content/Context;)J

    move-result-wide v3

    .line 137
    new-instance v7, Ljava/lang/Thread;

    new-instance v8, Laurabuyfix/GhUpdater$1;

    move-object v0, v8

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Laurabuyfix/GhUpdater$1;-><init>(Landroid/content/Context;Ljava/lang/String;JLandroid/os/Handler;Laurabuyfix/GhUpdater$CheckCallback;)V

    const-string p0, "gh-update-check"

    invoke-direct {v7, v8, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 159
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static chooseApkAsset(Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 1

    .line 295
    sget-object v0, Laurabuyfix/GhUpdater;->sAppCtx:Landroid/content/Context;

    invoke-static {p0, v0}, Laurabuyfix/GhUpdater;->chooseApkAsset(Lorg/json/JSONArray;Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static chooseApkAsset(Lorg/json/JSONArray;Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 299
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_5

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    .line 302
    :cond_1
    :try_start_0
    sget-object p1, Laurabuyfix/GhUpdater;->sAppCtx:Landroid/content/Context;

    :goto_0
    if-eqz p1, :cond_2

    .line 303
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    :cond_2
    move-object p1, v0

    .line 305
    :goto_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 306
    :goto_2
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const-string v5, ""

    const-string v6, "name"

    if-ge v3, v4, :cond_5

    .line 307
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_3

    .line 309
    :cond_3
    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 310
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".apk"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 312
    :cond_5
    invoke-static {v1, p1}, Laurabuyfix/GhUpdater;->pickApkAssetName(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_6

    return-object v0

    .line 314
    :cond_6
    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_8

    .line 315
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 316
    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    return-object v1

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_8
    :goto_5
    return-object v0
.end method

.method private static cleanNotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 24

    move-object/from16 v0, p0

    .line 404
    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 405
    :cond_0
    const-string v2, "\r\n"

    const-string v3, "\n"

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xd

    const/16 v5, 0xa

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 406
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    return-object v1

    .line 407
    :cond_1
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 408
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 409
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    .line 412
    :goto_0
    array-length v9, v2

    const/16 v10, 0x78

    if-ge v7, v9, :cond_13

    .line 413
    aget-object v9, v2, v7

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 414
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_2

    .line 415
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_12

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Laurabuyfix/GhUpdater;->addBullet(Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    goto/16 :goto_5

    .line 418
    :cond_2
    invoke-static {v9}, Laurabuyfix/GhUpdater;->stripMd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 419
    const-string v13, "#"

    invoke-virtual {v9, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 420
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_3

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Laurabuyfix/GhUpdater;->addBullet(Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 422
    :cond_3
    const-string v20, "SHA"

    const-string v21, "\u9a8c\u8bc1\u5b89\u88c5"

    const-string v13, "\u5b89\u88c5\u5305\u9009\u62e9"

    const-string v14, "\u5982\u4f55\u9009\u62e9"

    const-string v15, "\u5b89\u88c5\u5305\u8bf4\u660e"

    const-string v16, "\u4e0b\u8f7d\u5730\u5740"

    const-string v17, "\u4e0b\u8f7d\u65b9\u5f0f"

    const-string v18, "\u6821\u9a8c"

    const-string v19, "\u54c8\u5e0c"

    filled-new-array/range {v13 .. v21}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v12, v8}, Laurabuyfix/GhUpdater;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v8

    .line 423
    const-string v18, "\u4e3b\u8981\u6539\u52a8"

    const-string v19, "\u6539\u8fdb\u5185\u5bb9"

    const-string v13, "\u66f4\u65b0\u5185\u5bb9"

    const-string v14, "\u66f4\u65b0\u65e5\u5fd7"

    const-string v15, "\u66f4\u65b0\u8bf4\u660e"

    const-string v16, "\u672c\u6b21\u66f4\u65b0"

    const-string v17, "\u66f4\u65b0\u660e\u7ec6"

    filled-new-array/range {v13 .. v19}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Laurabuyfix/GhUpdater;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    goto/16 :goto_5

    :cond_4
    if-eqz v8, :cond_5

    goto/16 :goto_5

    .line 430
    :cond_5
    const-string v13, "!["

    invoke-virtual {v9, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_6

    goto/16 :goto_5

    .line 431
    :cond_6
    const-string v13, "http://"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_12

    const-string v13, "https://"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_7

    goto/16 :goto_5

    .line 432
    :cond_7
    const-string v13, "-coexist.apk"

    const-string v14, "-qq.apk"

    const-string v15, "MelodyMusicV"

    filled-new-array {v15, v13, v14}, [Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Laurabuyfix/GhUpdater;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v13, v10, :cond_8

    const-string v13, "\u4fee\u590d"

    const-string v14, "\u9002\u914d"

    const-string v15, "\u652f\u6301"

    const-string v10, "\u4f18\u5316"

    const-string v11, "\u65b0\u589e"

    filled-new-array {v15, v10, v11, v13, v14}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v10}, Laurabuyfix/GhUpdater;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_8

    .line 433
    const-string v22, "\u4e3b\u7248"

    const-string v23, "\u5171\u5b58\u7248\u4e0b\u8f7d"

    const-string v18, "\u5b89\u88c5\u5305"

    const-string v19, "\u4e0b\u8f7d"

    const-string v20, "\u9644\u4ef6"

    const-string v21, "\u7248\u672c\u9009\u62e9"

    filled-new-array/range {v18 .. v23}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v10}, Laurabuyfix/GhUpdater;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    goto/16 :goto_5

    .line 435
    :cond_8
    const-string v10, "\u70b9\u51fb\u4e0b\u8f7d\u5b89\u88c5\u5305"

    const-string v11, "\u76f4\u63a5\u4e0b\u8f7d"

    const-string v13, "Release \u9875\u9762"

    filled-new-array {v13, v10, v11}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v10}, Laurabuyfix/GhUpdater;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9

    goto/16 :goto_5

    .line 437
    :cond_9
    const-string v10, "^([-+*]|\\d+[.)\u3001])\\s+.*"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    const/4 v11, 0x1

    if-nez v10, :cond_b

    const-string v10, "\u2022"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    goto :goto_1

    :cond_a
    move v9, v6

    goto :goto_2

    :cond_b
    :goto_1
    move v9, v11

    .line 438
    :goto_2
    const-string v10, "^([-+*]|\\d+[.)\u3001])\\s*"

    invoke-virtual {v12, v10, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "^\u2022\\s*"

    invoke-virtual {v10, v12, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 439
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_c

    goto :goto_5

    :cond_c
    if-eqz v9, :cond_e

    .line 441
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_d

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Laurabuyfix/GhUpdater;->addBullet(Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 442
    :cond_d
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 444
    :cond_e
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-nez v9, :cond_f

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 445
    :cond_f
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    sub-int/2addr v9, v11

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v9

    const/16 v12, 0x3002

    if-eq v9, v12, :cond_11

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    sub-int/2addr v9, v11

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v9

    const v11, 0xff1b

    if-ne v9, v11, :cond_10

    goto :goto_3

    .line 450
    :cond_10
    const-string v9, " "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 446
    :cond_11
    :goto_3
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Laurabuyfix/GhUpdater;->addBullet(Ljava/util/List;Ljava/lang/String;)V

    .line 447
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 448
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    :goto_4
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    const/16 v10, 0x8

    if-lt v9, v10, :cond_12

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_12

    goto :goto_6

    :cond_12
    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 455
    :cond_13
    :goto_6
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_14

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    const/16 v8, 0x8

    if-ge v7, v8, :cond_14

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Laurabuyfix/GhUpdater;->addBullet(Ljava/util/List;Ljava/lang/String;)V

    .line 457
    :cond_14
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    const-string v8, "\u2026"

    if-eqz v7, :cond_16

    .line 459
    invoke-static/range {p0 .. p0}, Laurabuyfix/GhUpdater;->stripMd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "https?://\\S+"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 460
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x258

    if-le v1, v2, :cond_15

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_15
    return-object v0

    .line 463
    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 464
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    const/16 v9, 0x8

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 465
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    if-gt v10, v9, :cond_17

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_17

    invoke-interface {v4}, Ljava/util/List;->size()I

    :cond_17
    move v5, v6

    :goto_7
    if-ge v5, v7, :cond_1a

    .line 468
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 469
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v11, 0x78

    if-le v10, v11, :cond_18

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v12, 0x76

    invoke-virtual {v9, v6, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 470
    :cond_18
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v10, v12

    add-int/lit8 v10, v10, 0x3

    const/16 v12, 0x578

    if-le v10, v12, :cond_19

    goto :goto_8

    .line 471
    :cond_19
    const-string v10, "\u2022 "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 474
    :cond_1a
    :goto_8
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 475
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0x8

    if-gt v5, v6, :cond_1b

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    array-length v0, v2

    .line 478
    :cond_1b
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v6, :cond_1c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u2026\u5176\u4f59\u6539\u52a8\u89c1\u8be6\u60c5\u9875"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_1c
    return-object v1
.end method

.method public static compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    .locals 12

    .line 362
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    .line 363
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 364
    :goto_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    return v1

    .line 365
    :cond_2
    invoke-static {p0}, Laurabuyfix/GhUpdater;->numParts(Ljava/lang/String;)[J

    move-result-object p1

    .line 366
    invoke-static {v0}, Laurabuyfix/GhUpdater;->numParts(Ljava/lang/String;)[J

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eqz p1, :cond_7

    if-eqz v2, :cond_7

    .line 368
    array-length v5, p1

    array-length v6, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    move v6, v1

    :goto_2
    if-ge v6, v5, :cond_7

    .line 370
    array-length v7, p1

    const-wide/16 v8, 0x0

    if-ge v6, v7, :cond_3

    aget-wide v10, p1, v6

    goto :goto_3

    :cond_3
    move-wide v10, v8

    .line 371
    :goto_3
    array-length v7, v2

    if-ge v6, v7, :cond_4

    aget-wide v8, v2, v6

    :cond_4
    cmp-long v7, v10, v8

    if-eqz v7, :cond_6

    if-lez v7, :cond_5

    move v3, v4

    :cond_5
    return v3

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_7
    if-eqz p1, :cond_8

    if-eqz v2, :cond_8

    return v1

    .line 376
    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 377
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2d

    .line 378
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 379
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v2, :cond_9

    .line 380
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_9
    if-lez v0, :cond_a

    .line 381
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 382
    :cond_a
    const-string v0, "v"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 383
    :cond_b
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 384
    :cond_c
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    return v1

    .line 385
    :cond_d
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_e

    move v3, v4

    :cond_e
    return v3
.end method

.method private static varargs containsAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 489
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 490
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    if-eqz v3, :cond_1

    .line 491
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static extractVersionName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 345
    filled-new-array {p0, p1, p2}, [Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    :goto_0
    const/4 p2, 0x3

    if-ge p1, p2, :cond_2

    .line 346
    aget-object p2, p0, p1

    if-nez p2, :cond_0

    goto :goto_1

    .line 348
    :cond_0
    sget-object v0, Laurabuyfix/GhUpdater;->VER_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 349
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 350
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p0

    .line 351
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "V"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fetchFromRepo(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)Laurabuyfix/GhUpdater$Info;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 246
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://api.github.com/repos/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/releases?per_page=10"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/GhUpdater;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 247
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 248
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-eqz v2, :cond_d

    const/4 v2, 0x0

    const/4 v4, 0x0

    move v5, v2

    .line 252
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_a

    .line 253
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_8

    .line 254
    const-string v7, "draft"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_8

    const-string v7, "prerelease"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_0

    goto/16 :goto_4

    .line 255
    :cond_0
    const-string v7, "assets"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    move-object/from16 v8, p0

    .line 256
    invoke-static {v7, v8}, Laurabuyfix/GhUpdater;->chooseApkAsset(Lorg/json/JSONArray;Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_1

    goto/16 :goto_5

    .line 259
    :cond_1
    const-string v9, "tag_name"

    const-string v10, ""

    invoke-virtual {v6, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 260
    const-string v11, "name"

    invoke-virtual {v6, v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 261
    invoke-virtual {v7, v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 262
    invoke-static {v9, v12, v11}, Laurabuyfix/GhUpdater;->extractVersionName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_2

    .line 263
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_4

    :cond_2
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_3

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    goto :goto_1

    :cond_3
    move-object v12, v1

    .line 265
    :cond_4
    :goto_1
    new-instance v13, Laurabuyfix/GhUpdater$Info;

    invoke-direct {v13}, Laurabuyfix/GhUpdater$Info;-><init>()V

    .line 266
    iput-object v1, v13, Laurabuyfix/GhUpdater$Info;->currentVersion:Ljava/lang/String;

    move-wide/from16 v14, p3

    .line 267
    iput-wide v14, v13, Laurabuyfix/GhUpdater$Info;->currentCode:J

    .line 268
    iput-object v12, v13, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    .line 269
    iput-object v9, v13, Laurabuyfix/GhUpdater$Info;->remoteRawTag:Ljava/lang/String;

    .line 270
    const-string v9, "browser_download_url"

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v13, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    .line 271
    iput-object v11, v13, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    .line 272
    const-string v9, "size"

    move-object v11, v3

    const-wide/16 v2, 0x0

    invoke-virtual {v7, v9, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v13, Laurabuyfix/GhUpdater$Info;->apkSize:J

    .line 273
    const-string v2, "body"

    invoke-virtual {v6, v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/GhUpdater;->cleanNotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v13, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    .line 274
    const-string v2, "html_url"

    invoke-virtual {v6, v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v13, Laurabuyfix/GhUpdater$Info;->htmlUrl:Ljava/lang/String;

    .line 275
    iput-object v0, v13, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    .line 276
    iget-object v2, v13, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5

    goto :goto_6

    .line 278
    :cond_5
    invoke-static {v12, v1}, Laurabuyfix/GhUpdater;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_6

    const/4 v2, 0x1

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    :goto_2
    iput-boolean v2, v13, Laurabuyfix/GhUpdater$Info;->newer:Z

    if-nez v4, :cond_7

    goto :goto_3

    .line 282
    :cond_7
    iget-object v2, v13, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    iget-object v3, v4, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    invoke-static {v2, v3}, Laurabuyfix/GhUpdater;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_9

    :goto_3
    move-object v4, v13

    goto :goto_6

    :cond_8
    :goto_4
    move-object/from16 v8, p0

    :goto_5
    move-wide/from16 v14, p3

    move-object v11, v3

    :cond_9
    :goto_6
    add-int/lit8 v5, v5, 0x1

    move-object v3, v11

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_a
    if-eqz v4, :cond_c

    .line 290
    iget-boolean v0, v4, Laurabuyfix/GhUpdater$Info;->newer:Z

    if-nez v0, :cond_b

    iget-object v0, v4, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    iput-object v0, v4, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    :cond_b
    return-object v4

    .line 287
    :cond_c
    new-instance v1, Laurabuyfix/GhUpdater$NoReleaseException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u4ed3\u5e93 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u7684 Release \u4e2d\u6ca1\u6709\u627e\u5230 .apk \u9644\u4ef6\u3002\n\u8bf7\u4e0a\u4f20\u5b89\u88c5\u5305\u5230 Release Assets \u540e\u518d\u68c0\u67e5\u3002"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Laurabuyfix/GhUpdater$NoReleaseException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 248
    :cond_d
    new-instance v0, Laurabuyfix/GhUpdater$NoReleaseException;

    const-string v1, "\u4ed3\u5e93\u6682\u65e0 Release"

    invoke-direct {v0, v1}, Laurabuyfix/GhUpdater$NoReleaseException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static fetchLatest(Landroid/content/Context;Ljava/lang/String;J)Laurabuyfix/GhUpdater$Info;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    .line 164
    const-string v2, "software_update"

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 165
    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 166
    const-string v4, "iley127425658/"

    if-eqz v2, :cond_2

    .line 167
    const-string v5, "github_repo"

    invoke-interface {v2, v5, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 168
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    .line 169
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2f

    .line 170
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v6, :cond_1

    goto :goto_1

    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    if-eqz v2, :cond_3

    .line 173
    const-string v5, "resolved_github_repo"

    invoke-interface {v2, v5, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_3
    move-object v5, v1

    :goto_2
    if-eqz v5, :cond_4

    .line 174
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    .line 175
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    :cond_4
    const-string v5, "iley127425658/MelodyMusic"

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :catchall_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 182
    :try_start_0
    invoke-static {p0, v5, p1, p2, p3}, Laurabuyfix/GhUpdater;->fetchFromRepo(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)Laurabuyfix/GhUpdater$Info;

    move-result-object v6

    .line 183
    invoke-static {v2, v5}, Laurabuyfix/GhUpdater;->saveResolvedRepo(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v6

    .line 190
    :cond_5
    const-string v3, "https://api.github.com/users/iley127425658/repos?per_page=100&sort=updated"

    invoke-static {v3}, Laurabuyfix/GhUpdater;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 191
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 192
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v6, v0

    .line 193
    :goto_3
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    const-string v8, "full_name"

    const-string v9, ""

    if-ge v6, v7, :cond_9

    .line 194
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_6

    goto :goto_4

    .line 196
    :cond_6
    const-string v10, "fork"

    invoke-virtual {v7, v10, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_7

    goto :goto_4

    .line 197
    :cond_7
    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 198
    invoke-virtual {v8, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 201
    :cond_9
    new-instance v4, Laurabuyfix/GhUpdater$2;

    invoke-direct {v4}, Laurabuyfix/GhUpdater$2;-><init>()V

    invoke-static {v3, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 210
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    add-int/lit8 v7, v0, 0x1

    const/16 v10, 0xc

    if-lt v0, v10, :cond_a

    goto :goto_7

    .line 212
    :cond_a
    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_b

    :goto_6
    move v0, v7

    goto :goto_5

    .line 215
    :cond_b
    :try_start_1
    invoke-static {p0, v0, p1, p2, p3}, Laurabuyfix/GhUpdater;->fetchFromRepo(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)Laurabuyfix/GhUpdater$Info;

    move-result-object v1

    .line 216
    invoke-static {v2, v0}, Laurabuyfix/GhUpdater;->saveResolvedRepo(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v1

    :catchall_1
    move-exception v0

    .line 219
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    .line 223
    :cond_c
    :goto_7
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-nez p0, :cond_e

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_d

    goto :goto_8

    .line 224
    :cond_d
    new-instance p0, Laurabuyfix/GhUpdater$NoReleaseException;

    const-string p1, "GitHub \u8d26\u53f7 iley127425658 \u4e0b\u8fd8\u6ca1\u6709\u516c\u5f00\u4ed3\u5e93\u3002\n\n\u8bf7\u5148\u521b\u5efa\u4ed3\u5e93\u5e76\u53d1\u5e03 Release\uff08Tag \u5982 V4.0.2\uff09\uff0c\u540c\u65f6\u4e0a\u4f20 APK \u5b89\u88c5\u5305\u9644\u4ef6\u3002"

    invoke-direct {p0, p1}, Laurabuyfix/GhUpdater$NoReleaseException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 226
    :cond_e
    :goto_8
    new-instance p0, Laurabuyfix/GhUpdater$NoReleaseException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u6682\u672a\u5728 github.com/iley127425658 \u627e\u5230\u5305\u542b APK \u5b89\u88c5\u5305\u7684 Release\u3002\n\n\u8bf7\u786e\u8ba4\u5df2\u53d1\u5e03 Release\uff0cTag \u586b\u5199\u7248\u672c\u53f7\uff08\u5982 V4.0.2\uff09\uff0c\u5e76\u4e0a\u4f20 .apk \u9644\u4ef6\u3002"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_f

    .line 227
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_f

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\n\uff08"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\uff09"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_f
    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Laurabuyfix/GhUpdater$NoReleaseException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static fetchNativeJson(Ljava/lang/Object;)Ljava/lang/String;
    .locals 6

    .line 98
    invoke-static {}, Laurabuyfix/GhUpdater;->appContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 99
    invoke-static {p0}, Laurabuyfix/AppVer;->currentVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "V4.0.2-qq"

    :goto_0
    if-eqz p0, :cond_1

    .line 100
    invoke-static {p0}, Laurabuyfix/AppVer;->currentVersionCode(Landroid/content/Context;)J

    move-result-wide v1

    goto :goto_1

    :cond_1
    const-wide/32 v1, 0x2dc78e

    .line 102
    :goto_1
    :try_start_0
    invoke-static {p0, v0, v1, v2}, Laurabuyfix/GhUpdater;->fetchLatest(Landroid/content/Context;Ljava/lang/String;J)Laurabuyfix/GhUpdater$Info;

    move-result-object p0

    .line 103
    iget-object v3, p0, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object v3, p0, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    goto :goto_2

    :cond_2
    const-string v3, ""

    :goto_2
    sput-object v3, Laurabuyfix/GhUpdater;->sLastNotes:Ljava/lang/String;

    .line 104
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 107
    iget-boolean v4, p0, Laurabuyfix/GhUpdater$Info;->newer:Z

    if-eqz v4, :cond_3

    const-wide/16 v4, 0x1

    add-long/2addr v1, v4

    .line 108
    :cond_3
    const-string v4, "VersionCode"

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 109
    const-string v1, "VersionName"

    iget-boolean v2, p0, Laurabuyfix/GhUpdater$Info;->newer:Z

    if-eqz v2, :cond_4

    iget-object v0, p0, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    :cond_4
    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 110
    const-string v0, "ReleaseNoteURL"

    const-string v1, "auramod://github_release_notes"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 111
    const-string v0, "APKURL"

    iget-object v1, p0, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 112
    const-string v0, "APKSize"

    iget-wide v1, p0, Laurabuyfix/GhUpdater$Info;->apkSize:J

    invoke-virtual {v3, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 113
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 115
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static httpGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "HTTP "

    const-string v1, "GitHub API \u8bf7\u6c42\u9891\u7387\u53d7\u9650\uff08HTTP "

    const/4 v2, 0x0

    .line 515
    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v4, 0x2710

    .line 516
    :try_start_1
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x3a98

    .line 517
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 518
    const-string v4, "GET"

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 519
    const-string v4, "Accept"

    const-string v5, "application/vnd.github+json"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    const-string v4, "User-Agent"

    const-string v5, "MelodyMusic-GitHub-Updater"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x12c

    const/16 v6, 0xc8

    if-lt v4, v6, :cond_0

    if-ge v4, v5, :cond_0

    .line 522
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    .line 523
    :goto_0
    invoke-static {v2}, Laurabuyfix/GhUpdater;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lt v4, v6, :cond_4

    if-lt v4, v5, :cond_1

    goto :goto_1

    :cond_1
    if-eqz v2, :cond_2

    .line 533
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_2
    if-eqz v3, :cond_3

    .line 535
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    return-object v7

    :cond_4
    :goto_1
    const/16 v5, 0x193

    if-eq v4, v5, :cond_6

    const/16 v5, 0x1ad

    if-ne v4, v5, :cond_5

    goto :goto_2

    .line 528
    :cond_5
    :try_start_3
    new-instance v1, Ljava/lang/Exception;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " for "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 526
    :cond_6
    :goto_2
    new-instance p0, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\uff09\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p0

    goto :goto_3

    :catchall_1
    move-exception p0

    move-object v3, v2

    :goto_3
    if-eqz v2, :cond_7

    .line 533
    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    :cond_7
    if-eqz v3, :cond_8

    .line 535
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 536
    :cond_8
    throw p0
.end method

.method public static initContext(Landroid/content/Context;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 74
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Laurabuyfix/GhUpdater;->sAppCtx:Landroid/content/Context;

    :cond_0
    return-void
.end method

.method public static launchInstall(Landroid/content/Context;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 627
    const-string v0, "download"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    if-eqz v0, :cond_1

    .line 629
    invoke-virtual {v0, p1, p2}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 633
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 634
    const-string v0, "application/vnd.android.package-archive"

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0x10000001

    .line 635
    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 636
    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 631
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u672a\u627e\u5230\u5df2\u4e0b\u8f7d\u7684\u5b89\u88c5\u5305\u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 628
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u4e0b\u8f7d\u670d\u52a1\u4e0d\u53ef\u7528"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static numParts(Ljava/lang/String;)[J
    .locals 5

    .line 389
    sget-object v0, Laurabuyfix/GhUpdater;->NUM_CORE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 390
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x1

    .line 391
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 392
    array-length v0, p0

    new-array v0, v0, [J

    const/4 v2, 0x0

    .line 394
    :goto_0
    :try_start_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    .line 395
    aget-object v3, p0, v2

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    aput-wide v3, v0, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :catch_0
    return-object v1
.end method

.method static pickApkAssetName(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    .line 323
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 324
    :cond_0
    const-string v1, "com.melodymusic"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 325
    const-string v1, "-coexist.apk"

    const-string v2, "-qq.apk"

    if-eqz p1, :cond_1

    move-object v3, v1

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    if-eqz p1, :cond_2

    move-object v1, v2

    .line 329
    :cond_2
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object p1, v0

    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_4

    goto :goto_1

    .line 331
    :cond_4
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 332
    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_1

    :cond_5
    if-nez p1, :cond_6

    move-object p1, v2

    .line 334
    :cond_6
    invoke-virtual {v4, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    if-nez v0, :cond_7

    move-object v0, v2

    .line 335
    :cond_7
    invoke-virtual {v4, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    return-object v2

    :cond_8
    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    return-object p1

    :cond_a
    :goto_2
    return-object v0
.end method

.method private static priority(Ljava/lang/String;)I
    .locals 1

    .line 231
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 232
    const-string v0, "melodymusic"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 233
    :cond_0
    const-string v0, "melody"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 234
    :cond_1
    const-string v0, "aura"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x2

    return p0

    :cond_2
    const/4 p0, 0x3

    return p0
.end method

.method public static queryDownload(Landroid/content/Context;J)Laurabuyfix/GhUpdater$Progress;
    .locals 8

    .line 587
    new-instance v0, Laurabuyfix/GhUpdater$Progress;

    invoke-direct {v0}, Laurabuyfix/GhUpdater$Progress;-><init>()V

    .line 588
    iput-wide p1, v0, Laurabuyfix/GhUpdater$Progress;->id:J

    .line 589
    const-string v1, "download"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/DownloadManager;

    if-eqz p0, :cond_8

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gez v3, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v3, 0x0

    .line 593
    :try_start_0
    new-instance v4, Landroid/app/DownloadManager$Query;

    invoke-direct {v4}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v5, 0x1

    new-array v6, v5, [J

    const/4 v7, 0x0

    aput-wide p1, v6, v7

    invoke-virtual {v4, v6}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object p1

    .line 594
    invoke-virtual {p0, p1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 595
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 596
    iput-boolean v5, v0, Laurabuyfix/GhUpdater$Progress;->found:Z

    .line 597
    const-string p0, "status"

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    .line 598
    invoke-interface {v3, p0}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    iput p0, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    .line 599
    :cond_1
    const-string p0, "bytes_so_far"

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_2

    .line 600
    invoke-interface {v3, p0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p0

    iput-wide p0, v0, Laurabuyfix/GhUpdater$Progress;->downloaded:J

    .line 601
    :cond_2
    const-string p0, "total_size"

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_3

    .line 602
    invoke-interface {v3, p0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p0

    iput-wide p0, v0, Laurabuyfix/GhUpdater$Progress;->total:J

    .line 603
    :cond_3
    iget-wide p0, v0, Laurabuyfix/GhUpdater$Progress;->total:J

    cmp-long p0, p0, v1

    const/16 p1, 0x64

    if-lez p0, :cond_6

    .line 604
    iget-wide v1, v0, Laurabuyfix/GhUpdater$Progress;->downloaded:J

    const-wide/16 v4, 0x64

    mul-long/2addr v1, v4

    iget-wide v4, v0, Laurabuyfix/GhUpdater$Progress;->total:J

    div-long/2addr v1, v4

    long-to-int p0, v1

    if-gez p0, :cond_4

    goto :goto_0

    :cond_4
    if-le p0, p1, :cond_5

    move v7, p1

    goto :goto_0

    :cond_5
    move v7, p0

    .line 605
    :goto_0
    iput v7, v0, Laurabuyfix/GhUpdater$Progress;->percent:I

    goto :goto_1

    .line 606
    :cond_6
    iget p0, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    const/16 p2, 0x8

    if-ne p0, p2, :cond_7

    .line 607
    iput p1, v0, Laurabuyfix/GhUpdater$Progress;->percent:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    :goto_1
    if-eqz v3, :cond_8

    .line 613
    :goto_2
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_0
    if-eqz v3, :cond_8

    goto :goto_2

    :catchall_1
    :cond_8
    :goto_3
    return-object v0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 540
    const-string p0, ""

    return-object p0

    .line 541
    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    const/16 p0, 0x2000

    invoke-direct {v0, v1, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 542
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x1000

    .line 543
    new-array v1, v1, [C

    .line 545
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/BufferedReader;->read([C)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    .line 546
    invoke-virtual {p0, v1, v3, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 548
    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static removeDownload(Landroid/content/Context;J)V
    .locals 2

    .line 621
    :try_start_0
    const-string v0, "download"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/DownloadManager;

    if-eqz p0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    .line 622
    new-array v0, v0, [J

    const/4 v1, 0x0

    aput-wide p1, v0, v1

    invoke-virtual {p0, v0}, Landroid/app/DownloadManager;->remove([J)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static saveResolvedRepo(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 241
    :cond_0
    :try_start_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "resolved_github_repo"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static startDownload(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 556
    const-string v0, "download"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    if-eqz v0, :cond_2

    .line 558
    iget-object v1, p1, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 559
    new-instance v2, Landroid/app/DownloadManager$Request;

    invoke-direct {v2, v1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 560
    iget-object v1, p1, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v1, p1, Laurabuyfix/GhUpdater$Info;->remoteRawTag:Ljava/lang/String;

    .line 561
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "MelodyMusic v"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 562
    const-string v3, "\u4e0b\u8f7d\u66f4\u65b0"

    invoke-virtual {v2, v3}, Landroid/app/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 563
    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v2, v3}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    const/4 v3, 0x1

    .line 564
    invoke-virtual {v2, v3}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 567
    iget-object v3, p1, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, p1, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".apk"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p1, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    const-string v4, "MelodyMusic"

    .line 568
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 569
    iget-object p1, p1, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    goto :goto_1

    .line 571
    :cond_1
    invoke-static {p0, v1}, Laurabuyfix/AppVer;->apkFileName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 573
    :goto_1
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v2, p0, v1, p1}, Landroid/app/DownloadManager$Request;->setDestinationInExternalFilesDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 574
    invoke-virtual {v0, v2}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide p0

    return-wide p0

    .line 557
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u7cfb\u7edf\u4e0b\u8f7d\u670d\u52a1\u4e0d\u53ef\u7528"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static stripMd(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 497
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 498
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 499
    const-string v1, "!\\[([^\\]]*)\\]\\([^\\)]*\\)"

    const-string v2, "$1"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 500
    const-string v1, "\\[([^\\]]*)\\]\\([^\\)]*\\)"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 501
    const-string v1, "`+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 502
    const-string v1, "\\*\\*"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 503
    const-string v1, "__"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 504
    const-string v1, "~~"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 505
    const-string v1, "\\*"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 506
    const-string v1, "https?://\\S+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 507
    const-string v1, "^#+\\s*"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 508
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
