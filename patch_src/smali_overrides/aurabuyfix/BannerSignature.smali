.class public final Laurabuyfix/BannerSignature;
.super Ljava/lang/Object;
.source "BannerSignature.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/BannerSignature$PressBtn;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "localHomeSignature"

.field private static volatile MAIN:Landroid/os/Handler; = null

.field private static final PREFS:Ljava/lang/String; = "aura.settings"

.field private static final TAG:Ljava/lang/String; = "AuraBannerSig"

.field private static volatile mMkState:Ljava/lang/reflect/Method;

.field private static volatile mStateGet:Ljava/lang/reflect/Method;

.field private static volatile mStateSet:Ljava/lang/reflect/Method;

.field private static volatile sSigState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 63
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/BannerSignature;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)V
    .locals 0

    .line 54
    invoke-static {p0}, Laurabuyfix/BannerSignature;->showEditor(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;F)I
    .locals 0

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/BannerSignature;->hideIme(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/BannerSignature;->saveSignature(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static applyToWelcome(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 118
    :try_start_0
    invoke-static {}, Laurabuyfix/BannerSignature;->currentSig()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    return-object v0

    :catchall_0
    :cond_0
    return-object p0
.end method

.method private static ctx()Landroid/content/Context;
    .locals 5

    .line 68
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    .line 71
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 72
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    :cond_1
    return-object v0
.end method

.method private static currentSig()Ljava/lang/String;
    .locals 5

    .line 104
    invoke-static {}, Laurabuyfix/BannerSignature;->state()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 107
    :try_start_0
    sget-object v1, Laurabuyfix/BannerSignature;->mStateGet:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getValue"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/BannerSignature;->mStateGet:Ljava/lang/reflect/Method;

    .line 108
    :cond_0
    sget-object v1, Laurabuyfix/BannerSignature;->mStateGet:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 109
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 112
    :catchall_0
    :cond_1
    invoke-static {}, Laurabuyfix/BannerSignature;->readPrefsSig()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 580
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static findInstanceByClassName(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;
    .locals 13

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 543
    :cond_0
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 544
    new-instance v2, Ljava/util/IdentityHashMap;

    invoke-direct {v2}, Ljava/util/IdentityHashMap;-><init>()V

    const/4 v3, 0x0

    .line 545
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {p0, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 546
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, p0, v4}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move p0, v3

    .line 548
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_c

    add-int/lit8 v4, p0, 0x1

    const/16 v5, 0x5dc

    if-ge p0, v5, :cond_c

    .line 549
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    .line 550
    aget-object v5, p0, v3

    const/4 v6, 0x1

    .line 551
    aget-object p0, p0, v6

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez v5, :cond_1

    goto/16 :goto_3

    .line 553
    :cond_1
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    return-object v5

    :cond_2
    if-lt p0, p2, :cond_3

    goto/16 :goto_3

    .line 555
    :cond_3
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    .line 556
    invoke-virtual {v7}, Ljava/lang/Class;->isArray()Z

    move-result v8

    if-nez v8, :cond_b

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "java."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_b

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "kotlin."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_b

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "android."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto/16 :goto_3

    .line 558
    :cond_4
    :try_start_0
    invoke-virtual {v7}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 559
    array-length v8, v7

    move v9, v3

    :goto_1
    if-ge v9, v8, :cond_b

    aget-object v10, v7, v9

    .line 560
    invoke-virtual {v10}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v11

    .line 561
    invoke-static {v11}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v12

    if-nez v12, :cond_a

    invoke-static {v11}, Ljava/lang/reflect/Modifier;->isTransient(I)Z

    move-result v11

    if-eqz v11, :cond_5

    goto :goto_2

    .line 562
    :cond_5
    invoke-virtual {v10}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v11

    .line 563
    invoke-virtual {v11}, Ljava/lang/Class;->isPrimitive()Z

    move-result v12

    if-nez v12, :cond_a

    const-class v12, Ljava/lang/String;

    if-eq v11, v12, :cond_a

    invoke-virtual {v11}, Ljava/lang/Class;->isArray()Z

    move-result v11

    if-eqz v11, :cond_6

    goto :goto_2

    .line 565
    :cond_6
    :try_start_1
    invoke-virtual {v10, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 566
    invoke-virtual {v10, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_a

    .line 567
    invoke-virtual {v2, v10}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    goto :goto_2

    .line 568
    :cond_7
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    .line 569
    invoke-virtual {v11, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    return-object v10

    .line 570
    :cond_8
    instance-of v11, v10, Ljava/lang/CharSequence;

    if-nez v11, :cond_a

    instance-of v11, v10, Ljava/lang/Number;

    if-nez v11, :cond_a

    instance-of v11, v10, Ljava/lang/Boolean;

    if-nez v11, :cond_a

    instance-of v11, v10, Ljava/lang/Class;

    if-eqz v11, :cond_9

    goto :goto_2

    .line 571
    :cond_9
    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v10, v11}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v10, v11, v3

    add-int/lit8 v10, p0, 0x1

    .line 572
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v11, v6

    invoke-virtual {v1, v11}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_a
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :catchall_1
    :cond_b
    :goto_3
    move p0, v4

    goto/16 :goto_0

    :cond_c
    return-object v0
.end method

.method public static getSummary()Ljava/lang/String;
    .locals 2

    .line 136
    :try_start_0
    invoke-static {}, Laurabuyfix/BannerSignature;->readPrefsSig()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    return-object v0

    :catchall_0
    :cond_0
    const-string v0, "\u70b9\u51fb\u8bbe\u7f6e\u4e2a\u6027\u7b7e\u540d\uff08\u663e\u793a\u5728\u9996\u9875\u6a2a\u5e45\u4e0a\uff09"

    return-object v0
.end method

.method public static getSummaryForRow()Ljava/lang/String;
    .locals 2

    .line 129
    invoke-static {}, Laurabuyfix/BannerSignature;->currentSig()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 130
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "\u70b9\u51fb\u8bbe\u7f6e\u4e2a\u6027\u7b7e\u540d\uff08\u663e\u793a\u5728\u9996\u9875\u6a2a\u5e45\u4e0a\uff09"

    return-object v0
.end method

.method private static hideIme(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1

    :try_start_0
    const-string v0, "input_method"

    .line 395
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p0, :cond_0

    .line 396
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static onRowClick()V
    .locals 2

    .line 143
    sget-object v0, Laurabuyfix/BannerSignature;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/BannerSignature$1;

    invoke-direct {v1}, Laurabuyfix/BannerSignature$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static readPrefsSig()Ljava/lang/String;
    .locals 3

    const-string v0, ""

    .line 84
    :try_start_0
    invoke-static {}, Laurabuyfix/BannerSignature;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "localHomeSignature"

    .line 85
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    :catchall_0
    :goto_1
    return-object v0
.end method

.method private static saveSignature(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 7

    const-string p0, "AuraBannerSig"

    const-string v0, "signature saved: \""

    .line 462
    :try_start_0
    invoke-static {}, Laurabuyfix/BannerSignature;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 463
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "localHomeSignature"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 466
    :cond_0
    invoke-static {}, Laurabuyfix/BannerSignature;->state()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 468
    sget-object v2, Laurabuyfix/BannerSignature;->mStateSet:Ljava/lang/reflect/Method;

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setValue"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/BannerSignature;->mStateSet:Ljava/lang/reflect/Method;

    .line 469
    :cond_1
    sget-object v2, Laurabuyfix/BannerSignature;->mStateSet:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    :cond_2
    invoke-static {p1}, Laurabuyfix/BannerSignature;->trySyncNativeV50(Ljava/lang/String;)V

    .line 474
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "saveSignature err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static showEditor(Landroid/app/Activity;)V
    .locals 16

    move-object/from16 v0, p0

    .line 184
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    if-eqz v1, :cond_1

    const v2, -0x9d5f01

    goto :goto_1

    :cond_1
    const v2, -0xcb7d01

    :goto_1
    const/4 v5, -0x1

    if-eqz v1, :cond_2

    const v6, -0xe2e1da

    goto :goto_2

    :cond_2
    move v6, v5

    :goto_2
    if-eqz v1, :cond_3

    const v7, -0xd6d4cb

    goto :goto_3

    :cond_3
    const v7, -0xc0a06

    :goto_3
    if-eqz v1, :cond_4

    const v8, -0xc0b08

    goto :goto_4

    :cond_4
    const v8, -0xe4e3de

    :goto_4
    if-eqz v1, :cond_5

    const v9, -0x656358

    goto :goto_5

    :cond_5
    const v9, -0x848278

    :goto_5
    if-eqz v1, :cond_6

    const v10, -0xd4d2c8

    goto :goto_6

    :cond_6
    const v10, -0xf0d09

    .line 192
    :goto_6
    new-instance v11, Landroid/app/Dialog;

    const v12, 0x1030010

    invoke-direct {v11, v0, v12}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 193
    invoke-virtual {v11, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 195
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 197
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 198
    invoke-virtual {v13, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x41d00000    # 26.0f

    .line 199
    invoke-static {v0, v6}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v13, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 200
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x41b00000    # 22.0f

    .line 201
    invoke-static {v0, v6}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v13, 0x41c00000    # 24.0f

    .line 202
    invoke-static {v0, v13}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x41a00000    # 20.0f

    invoke-static {v0, v14}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v12, v6, v13, v6, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 204
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v13, "\u7f16\u8f91\u4e2a\u6027\u7b7e\u540d"

    .line 205
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41900000    # 18.0f

    .line 206
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 207
    sget-object v15, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 208
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 209
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v15, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v15, "\u7b7e\u540d\u663e\u793a\u5728\u9996\u9875\u6a2a\u5e45\u6635\u79f0\u4e0a\u65b9\uff0c\u7559\u7a7a\u6062\u590d\u9ed8\u8ba4\u300c\u6b22\u8fce\uff0c\u300d"

    .line 212
    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v15, 0x41480000    # 12.5f

    .line 213
    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 214
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41000000    # 8.0f

    .line 216
    invoke-static {v0, v13}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v15, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 217
    invoke-virtual {v12, v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 220
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 221
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 222
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v7, 0x41700000    # 15.0f

    .line 223
    invoke-static {v0, v7}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v6, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v15, 0x3f99999a    # 1.2f

    .line 224
    invoke-static {v0, v15}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v6, v15, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 225
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 226
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v15, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41900000    # 18.0f

    .line 227
    invoke-static {v0, v13}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v15, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 228
    invoke-virtual {v12, v5, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 231
    invoke-virtual {v13, v4}, Landroid/widget/EditText;->setBackgroundColor(I)V

    const/16 v15, 0x4001

    .line 232
    invoke-virtual {v13, v15}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v15, 0x3

    .line 233
    invoke-virtual {v13, v15}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 234
    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setMinLines(I)V

    new-array v15, v3, [Landroid/text/InputFilter;

    .line 235
    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v14, 0x1e

    invoke-direct {v3, v14}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v3, v15, v4

    invoke-virtual {v13, v15}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 236
    invoke-virtual {v13, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 237
    invoke-virtual {v13, v8}, Landroid/widget/EditText;->setTextColor(I)V

    if-eqz v1, :cond_7

    const v3, -0x99978b

    goto :goto_7

    :cond_7
    const v3, -0x504e44

    .line 238
    :goto_7
    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    const-string v3, "\u4f8b\u5982\uff1a\u628a\u751f\u6d3b\u8c03\u6210\u81ea\u5df1\u559c\u6b22\u7684\u9891\u9053"

    .line 239
    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 240
    invoke-static {v0, v7}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v15, 0x41500000    # 13.0f

    invoke-static {v0, v15}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v7}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v0, v15}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v13, v3, v4, v7, v14}, Landroid/widget/EditText;->setPadding(IIII)V

    if-eqz v1, :cond_8

    const v1, 0x4462a0ff

    goto :goto_8

    :cond_8
    const v1, 0x443482ff

    .line 241
    :goto_8
    invoke-virtual {v13, v1}, Landroid/widget/EditText;->setHighlightColor(I)V

    .line 244
    :try_start_0
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 245
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x40000000    # 2.0f

    .line 246
    invoke-static {v0, v3}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v0, v4}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 247
    invoke-virtual {v13, v1}, Landroid/widget/EditText;->setTextCursorDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 250
    :catchall_0
    invoke-static {}, Laurabuyfix/BannerSignature;->currentSig()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 251
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x1e

    if-le v3, v4, :cond_9

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 252
    :cond_9
    invoke-virtual {v13, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 253
    invoke-virtual {v13}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v13, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 254
    new-instance v1, Laurabuyfix/BannerSignature$2;

    invoke-direct {v1, v6, v0, v2}, Laurabuyfix/BannerSignature$2;-><init>(Landroid/graphics/drawable/GradientDrawable;Landroid/app/Activity;I)V

    invoke-virtual {v13, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 259
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41300000    # 11.0f

    .line 262
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 263
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x5

    .line 264
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 265
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-interface {v4}, Landroid/text/Editable;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/30"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 266
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v7, -0x1

    invoke-direct {v3, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 267
    invoke-static {v0, v4}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 268
    invoke-virtual {v5, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    new-instance v3, Laurabuyfix/BannerSignature$3;

    invoke-direct {v3, v1}, Laurabuyfix/BannerSignature$3;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const v1, 0x3fb33333    # 1.4f

    .line 276
    invoke-static {v0, v1}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v6, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 278
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 279
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 280
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 281
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 282
    invoke-static {v0, v4}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 283
    invoke-virtual {v12, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    new-instance v3, Laurabuyfix/BannerSignature$PressBtn;

    invoke-direct {v3, v0}, Laurabuyfix/BannerSignature$PressBtn;-><init>(Landroid/content/Context;)V

    .line 286
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    const-string v5, "\u6e05\u7a7a"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    const/high16 v5, 0x41580000    # 13.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 289
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, 0x0

    .line 290
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x41500000    # 13.0f

    .line 291
    invoke-static {v0, v6}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v6, v7

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 292
    invoke-virtual {v3, v4}, Laurabuyfix/BannerSignature$PressBtn;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 293
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    invoke-static {v0, v15}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v15}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v4, v6, v5, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 294
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v0, v5}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, -0x2

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 295
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    new-instance v4, Laurabuyfix/BannerSignature$4;

    invoke-direct {v4, v0, v13, v11}, Laurabuyfix/BannerSignature$4;-><init>(Landroid/app/Activity;Landroid/widget/EditText;Landroid/app/Dialog;)V

    iput-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->onTap:Ljava/lang/Runnable;

    .line 304
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 305
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v0, v6}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v9, 0x0

    invoke-direct {v4, v9, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 306
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    new-instance v3, Laurabuyfix/BannerSignature$PressBtn;

    invoke-direct {v3, v0}, Laurabuyfix/BannerSignature$PressBtn;-><init>(Landroid/content/Context;)V

    .line 309
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    const-string v7, "\u53d6\u6d88"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 311
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 312
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 313
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 314
    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v8, 0x41500000    # 13.0f

    .line 315
    invoke-static {v0, v8}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v8, v9

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 316
    invoke-virtual {v3, v4}, Laurabuyfix/BannerSignature$PressBtn;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 317
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x429c0000    # 78.0f

    invoke-static {v0, v8}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v5}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 318
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 319
    new-instance v4, Laurabuyfix/BannerSignature$5;

    invoke-direct {v4, v0, v13, v11}, Laurabuyfix/BannerSignature$5;-><init>(Landroid/app/Activity;Landroid/widget/EditText;Landroid/app/Dialog;)V

    iput-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->onTap:Ljava/lang/Runnable;

    .line 326
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 327
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v15}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v6}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    new-instance v3, Laurabuyfix/BannerSignature$PressBtn;

    invoke-direct {v3, v0}, Laurabuyfix/BannerSignature$PressBtn;-><init>(Landroid/content/Context;)V

    .line 330
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    const-string v8, "\u4fdd\u5b58"

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 332
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 333
    iget-object v4, v3, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 334
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 335
    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 336
    invoke-static {v0, v2}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 337
    invoke-virtual {v3, v4}, Laurabuyfix/BannerSignature$PressBtn;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 338
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42a80000    # 84.0f

    invoke-static {v0, v4}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v5}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    new-instance v1, Laurabuyfix/BannerSignature$6;

    invoke-direct {v1, v13, v0, v11}, Laurabuyfix/BannerSignature$6;-><init>(Landroid/widget/EditText;Landroid/app/Activity;Landroid/app/Dialog;)V

    iput-object v1, v3, Laurabuyfix/BannerSignature$PressBtn;->onTap:Ljava/lang/Runnable;

    .line 348
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41e00000    # 28.0f

    .line 349
    invoke-static {v0, v2}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 350
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x43a40000    # 328.0f

    invoke-static {v0, v4}, Laurabuyfix/BannerSignature;->dp(Landroid/content/Context;F)I

    move-result v4

    const/16 v5, 0x11

    const/4 v7, -0x2

    invoke-direct {v3, v4, v7, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 351
    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 352
    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 353
    invoke-virtual {v1, v12, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x0

    .line 354
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 356
    invoke-static {v1}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v11, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    const/4 v1, 0x1

    .line 357
    invoke-virtual {v11, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 358
    invoke-virtual {v11, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 359
    invoke-virtual {v11}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 361
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x2

    .line 362
    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    const v2, 0x3ec28f5c    # 0.38f

    .line 363
    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    const/16 v2, 0x14

    .line 364
    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 365
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const/4 v3, -0x1

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 366
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const/4 v3, -0x2

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    :cond_a
    const/4 v2, 0x0

    .line 368
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    const v3, 0x3f6e147b    # 0.93f

    .line 369
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 370
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 371
    invoke-virtual {v11}, Landroid/app/Dialog;->show()V

    if-eqz v1, :cond_b

    .line 374
    :try_start_1
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const/4 v4, -0x1

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 375
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const/4 v4, -0x2

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 376
    invoke-virtual {v1, v5}, Landroid/view/Window;->setGravity(I)V

    .line 377
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 380
    :catchall_1
    :cond_b
    invoke-virtual {v12}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0xfa

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3ea3d70a    # 0.32f

    const v5, 0x3f3851ec    # 0.72f

    invoke-direct {v3, v4, v5, v2, v6}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 381
    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 382
    invoke-virtual {v13}, Landroid/widget/EditText;->requestFocus()Z

    .line 383
    new-instance v1, Laurabuyfix/BannerSignature$7;

    invoke-direct {v1, v0, v13}, Laurabuyfix/BannerSignature$7;-><init>(Landroid/app/Activity;Landroid/widget/EditText;)V

    const-wide/16 v2, 0x78

    invoke-virtual {v13, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static sp()Landroid/content/SharedPreferences;
    .locals 3

    .line 78
    invoke-static {}, Laurabuyfix/BannerSignature;->ctx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "aura.settings"

    const/4 v2, 0x0

    .line 79
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static declared-synchronized state()Ljava/lang/Object;
    .locals 8

    const-string v0, "state init err: "

    const-class v1, Laurabuyfix/BannerSignature;

    monitor-enter v1

    .line 93
    :try_start_0
    sget-object v2, Laurabuyfix/BannerSignature;->sSigState:Ljava/lang/Object;

    if-eqz v2, :cond_0

    sget-object v0, Laurabuyfix/BannerSignature;->sSigState:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v1

    return-object v0

    .line 95
    :cond_0
    :try_start_1
    sget-object v2, Laurabuyfix/BannerSignature;->mMkState:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_1

    const-string v2, "xl2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v5, "Z"

    new-array v6, v4, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Object;

    aput-object v7, v6, v3

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/BannerSignature;->mMkState:Ljava/lang/reflect/Method;

    .line 96
    :cond_1
    sget-object v2, Laurabuyfix/BannerSignature;->mMkState:Ljava/lang/reflect/Method;

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {}, Laurabuyfix/BannerSignature;->readPrefsSig()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Laurabuyfix/BannerSignature;->sSigState:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    const-string v3, "AuraBannerSig"

    .line 98
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    :goto_0
    sget-object v0, Laurabuyfix/BannerSignature;->sSigState:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v1

    return-object v0

    :catchall_1
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static topActivity()Landroid/app/Activity;
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    .line 157
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 158
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "mActivities"

    .line 159
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x1

    .line 160
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 161
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-eqz v1, :cond_4

    .line 163
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, "activity"

    if-eqz v4, :cond_2

    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 164
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 165
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 166
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/Activity;

    if-eqz v5, :cond_0

    .line 167
    invoke-virtual {v5}, Landroid/app/Activity;->isFinishing()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 168
    :cond_1
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "paused"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 169
    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 170
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    return-object v5

    .line 172
    :cond_2
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 173
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 174
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 175
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    if-eqz v2, :cond_3

    .line 176
    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v4, :cond_3

    return-object v2

    :catchall_0
    :cond_4
    return-object v0
.end method

.method private static trySyncNativeV50(Ljava/lang/String;)V
    .locals 13

    const-string v0, "AuraBannerSig"

    .line 482
    :try_start_0
    invoke-static {}, Laurabuyfix/BannerSignature;->topActivity()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 484
    :cond_0
    invoke-static {}, Laurabuyfix/HomeRefresh;->getV50()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, "v50"

    const/4 v3, 0x4

    .line 485
    invoke-static {v1, v2, v3}, Laurabuyfix/BannerSignature;->findInstanceByClassName(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v2

    :cond_1
    if-nez v2, :cond_2

    return-void

    .line 487
    :cond_2
    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    .line 488
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "x"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    .line 489
    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 490
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "t"

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    return-void

    .line 494
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v3

    array-length v4, v3

    const/4 v6, 0x0

    move v7, v5

    :goto_0
    if-ge v7, v4, :cond_6

    aget-object v8, v3, v7

    if-eqz v6, :cond_4

    .line 495
    invoke-virtual {v8}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    array-length v9, v9

    invoke-virtual {v6}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    array-length v10, v10

    if-le v9, v10, :cond_5

    :cond_4
    move-object v6, v8

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_6
    if-nez v6, :cond_7

    return-void

    .line 498
    :cond_7
    invoke-virtual {v6}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    .line 499
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v4

    .line 500
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 501
    array-length v8, v4

    move v9, v5

    :goto_1
    if-ge v9, v8, :cond_9

    aget-object v10, v4, v9

    invoke-virtual {v10}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v11

    invoke-static {v11}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v11

    if-nez v11, :cond_8

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 502
    :cond_9
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v4

    array-length v8, v3

    if-ge v4, v8, :cond_a

    return-void

    .line 504
    :cond_a
    array-length v4, v3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v8, -0x1

    move v9, v5

    .line 506
    :goto_2
    array-length v10, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v11, "V"

    if-ge v9, v10, :cond_c

    .line 507
    :try_start_1
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/reflect/Field;

    const/4 v12, 0x1

    .line 508
    invoke-virtual {v10, v12}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 509
    invoke-virtual {v10, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    aput-object v12, v4, v9

    .line 510
    invoke-virtual {v10}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    move v8, v9

    :cond_b
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_c
    if-ltz v8, :cond_d

    .line 512
    aget-object v1, v3, v8

    const-class v9, Ljava/lang/String;

    if-eq v1, v9, :cond_f

    .line 514
    :cond_d
    :goto_3
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v5, v1, :cond_f

    .line 515
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    array-length v1, v3

    if-ge v5, v1, :cond_e

    aget-object v1, v3, v5

    const-class v9, Ljava/lang/String;

    if-ne v1, v9, :cond_e

    move v8, v5

    goto :goto_4

    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_f
    :goto_4
    if-gez v8, :cond_10

    return-void

    .line 519
    :cond_10
    aput-object p0, v4, v8

    .line 520
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "nc2"

    .line 522
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 523
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v4

    new-instance v5, Laurabuyfix/BannerSignature$8;

    invoke-direct {v5, p0}, Laurabuyfix/BannerSignature$8;-><init>(Ljava/lang/Object;)V

    invoke-static {v3, v4, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    .line 533
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "S5"

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 534
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "native v50.S5 synced signature OK"

    .line 535
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception p0

    .line 537
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "native sync optional err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    return-void
.end method
