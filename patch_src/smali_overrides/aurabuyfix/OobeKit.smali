.class public final Laurabuyfix/OobeKit;
.super Ljava/lang/Object;
.source "OobeKit.java"


# static fields
.field public static final STEP_AGREEMENTS:I = 0x2

.field public static final STEP_COMPLETE:I = 0x4

.field public static final STEP_FEATURES:I = 0x3

.field public static final STEP_LEGAL:I = 0x5

.field public static final STEP_PREP:I = 0x1

.field public static final STEP_WELCOME:I = 0x0

.field public static volatile agreed:Z = false

.field public static volatile cardIndex:I

.field public static volatile legalDoc:I

.field private static final sCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile sFlowView:Laurabuyfix/OobeFlowView;

.field private static volatile sModel:Ljava/lang/Object;

.field private static volatile sOnFinished:Ljava/lang/Object;

.field private static volatile sSessionMounted:Z

.field public static volatile step:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Laurabuyfix/OobeKit;->sCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 36
    sput-boolean v1, Laurabuyfix/OobeKit;->sSessionMounted:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)Landroid/content/Context;
    .registers 1

    .line 19
    invoke-static {p0}, Laurabuyfix/OobeKit;->modelContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;)V
    .registers 1

    .line 19
    invoke-static {p0}, Laurabuyfix/OobeKit;->mountOverlay(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$200()Laurabuyfix/OobeFlowView;
    .registers 1

    .line 19
    sget-object v0, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;

    return-object v0
.end method

.method static synthetic access$202(Laurabuyfix/OobeFlowView;)Laurabuyfix/OobeFlowView;
    .registers 1

    .line 19
    sput-object p0, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;

    return-object p0
.end method

.method public static complete(Ljava/lang/Object;)V
    .registers 7

    .line 158
    const-string v0, "a"

    .line 0
    const-string v1, "complete callback err "

    .line 158
    sget-object v2, Laurabuyfix/OobeKit;->sCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-nez v2, :cond_f

    return-void

    .line 159
    :cond_f
    const-string v2, "OobeKit.complete called"

    const/4 v5, 0x0

    invoke-static {v5, v2, v3}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 160
    :try_start_15
    instance-of v2, p0, Landroid/content/Context;

    if-eqz v2, :cond_1c

    check-cast p0, Landroid/content/Context;

    goto :goto_20

    :cond_1c
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object p0

    :goto_20
    invoke-static {p0}, Laurabuyfix/OobeKit;->unmountOverlay(Landroid/content/Context;)V
    :try_end_23
    .catchall {:try_start_15 .. :try_end_23} :catchall_23

    .line 162
    :catchall_23
    :try_start_23
    sget-object p0, Laurabuyfix/OobeKit;->sOnFinished:Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_23 .. :try_end_25} :catchall_56

    if-nez p0, :cond_28

    return-void

    .line 165
    :cond_28
    :try_start_28
    const-string v2, "lc2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 166
    invoke-virtual {v2, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catchall {:try_start_28 .. :try_end_35} :catchall_36

    goto :goto_68

    .line 169
    :catchall_36
    :try_start_36
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 170
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 171
    invoke-virtual {v0, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_44
    .catchall {:try_start_36 .. :try_end_44} :catchall_45

    goto :goto_68

    :catchall_45
    move-exception p0

    .line 173
    :try_start_46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0, v4}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_55
    .catchall {:try_start_46 .. :try_end_55} :catchall_56

    goto :goto_68

    :catchall_56
    move-exception p0

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "complete err "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0, v4}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    :goto_68
    return-void
.end method

.method private static ensureLangJson(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7

    const-string v0, "languages/"

    .line 202
    :try_start_2
    const-string v1, "ew2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 203
    const-string v2, "en"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    const-string v2, "b"

    goto :goto_15

    :cond_13
    const-string v2, "c"

    :goto_15
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    .line 204
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 205
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getValue"

    invoke-virtual {v3, v4, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 206
    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 207
    instance-of v3, v2, Lorg/json/JSONObject;

    if-eqz v3, :cond_39

    check-cast v2, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v2

    if-lez v2, :cond_39

    return-void

    .line 208
    :cond_39
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/OobeKit;->readAssetJson(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_51

    return-void

    .line 210
    :cond_51
    const-string p1, "strings"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_5a

    goto :goto_5b

    :cond_5a
    move-object p0, p1

    .line 212
    :goto_5b
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "setValue"

    const-class v2, Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_72
    .catchall {:try_start_2 .. :try_end_72} :catchall_72

    :catchall_72
    return-void
.end method

.method private static findActivityFrom(Landroid/content/Context;)Landroid/app/Activity;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x0

    if-eqz p0, :cond_1e

    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x10

    if-ge v0, v3, :cond_1e

    .line 148
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_11

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 149
    :cond_11
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-nez v0, :cond_16

    return-object v1

    .line 150
    :cond_16
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    move v0, v2

    goto :goto_1

    :cond_1e
    return-object v1
.end method

.method public static getCloudSource()Ljava/lang/String;
    .registers 4

    .line 230
    const-string v0, "all"

    :try_start_2
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v1

    .line 231
    const-string v2, "aura.settings"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "cloudSource"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 232
    const-string v2, "netease"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "qq"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "kugou"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_2f
    .catchall {:try_start_2 .. :try_end_2f} :catchall_32

    if-eqz v2, :cond_32

    :cond_31
    return-object v1

    :catchall_32
    :cond_32
    return-object v0
.end method

.method private static modelContext(Ljava/lang/Object;)Landroid/content/Context;
    .registers 1

    .line 155
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized mountOverlay(Landroid/content/Context;)V
    .registers 9

    const-string v0, "mountOverlay err "

    const-class v1, Laurabuyfix/OobeKit;

    monitor-enter v1

    const/4 v2, 0x1

    if-eqz p0, :cond_a

    move-object v3, p0

    goto :goto_e

    .line 94
    :cond_a
    :try_start_a
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v3

    .line 95
    :goto_e
    invoke-static {v3}, Laurabuyfix/OobeKit;->findActivityFrom(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v4

    if-nez v4, :cond_18

    .line 96
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v4

    :cond_18
    if-nez v4, :cond_22

    .line 98
    const-string v4, "mountOverlay no activity yet"

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_20
    .catchall {:try_start_a .. :try_end_20} :catchall_4b

    .line 99
    monitor-exit v1

    return-void

    .line 101
    :cond_22
    :try_start_22
    sput-boolean v2, Laurabuyfix/OobeKit;->sSessionMounted:Z

    .line 102
    invoke-static {v4}, Laurabuyfix/OobeCrashShield;->onEnter(Landroid/content/Context;)V

    .line 103
    sget-object v3, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;

    if-eqz v3, :cond_35

    sget-object v3, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;

    invoke-virtual {v3}, Laurabuyfix/OobeFlowView;->getParent()Landroid/view/ViewParent;

    move-result-object v3
    :try_end_31
    .catchall {:try_start_22 .. :try_end_31} :catchall_4b

    if-eqz v3, :cond_35

    .line 104
    monitor-exit v1

    return-void

    .line 107
    :cond_35
    :try_start_35
    sget-object v3, Laurabuyfix/OobeKit;->sModel:Ljava/lang/Object;

    .line 108
    sget-object v5, Laurabuyfix/OobeKit;->sOnFinished:Ljava/lang/Object;

    .line 109
    new-instance v6, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 110
    new-instance v7, Laurabuyfix/OobeKit$2;

    invoke-direct {v7, v4, v3, v5}, Laurabuyfix/OobeKit$2;-><init>(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_4a
    .catchall {:try_start_35 .. :try_end_4a} :catchall_4b

    goto :goto_5b

    :catchall_4b
    move-exception v3

    .line 127
    :try_start_4c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_5b
    .catchall {:try_start_4c .. :try_end_5b} :catchall_5d

    .line 129
    :goto_5b
    monitor-exit v1

    return-void

    :catchall_5d
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method private static pushOhFromPrefs(Landroid/content/Context;)V
    .registers 8

    .line 250
    const-string v0, "fj7"

    if-nez p0, :cond_5

    return-void

    .line 252
    :cond_5
    :try_start_5
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "o"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 253
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 254
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_72

    .line 257
    :try_start_22
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v2
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_27

    goto :goto_28

    :catchall_27
    move-object v2, v3

    .line 258
    :goto_28
    :try_start_28
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "x"

    invoke-virtual {v4, v5, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 259
    invoke-virtual {v4, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 260
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "l"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 261
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 262
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "setValue"

    const-class v6, Ljava/lang/Object;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v4, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "p"

    const-class v2, Landroid/content/Context;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 265
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_72
    .catchall {:try_start_28 .. :try_end_72} :catchall_72

    :catchall_72
    return-void
.end method

.method public static rankOf(I)I
    .registers 4

    if-eqz p0, :cond_15

    const/4 v0, 0x1

    if-eq p0, v0, :cond_14

    const/4 v0, 0x2

    if-eq p0, v0, :cond_14

    const/4 v0, 0x4

    const/4 v1, 0x3

    if-eq p0, v1, :cond_14

    const/4 v2, 0x5

    if-eq p0, v0, :cond_13

    if-eq p0, v2, :cond_12

    return p0

    :cond_12
    return v1

    :cond_13
    return v2

    :cond_14
    return v0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method private static readAssetJson(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 218
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 219
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    .line 220
    new-array v0, v0, [B

    .line 222
    :goto_11
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_11

    .line 223
    :cond_1d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 224
    new-instance p0, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_35

    return-object p0

    :catchall_35
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readAssetText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 280
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 281
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    .line 282
    new-array v0, v0, [B

    .line 284
    :goto_11
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_11

    .line 285
    :cond_1d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 286
    new-instance p0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_30

    return-object p0

    :catchall_30
    const/4 p0, 0x0

    return-object p0
.end method

.method public static readLegal(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;
    .registers 5

    if-nez p1, :cond_5

    .line 271
    const-string p1, "user_agreement.txt"

    goto :goto_d

    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    const-string p1, "disclaimer.txt"

    goto :goto_d

    :cond_b
    const-string p1, "privacy.txt"

    .line 272
    :goto_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "legal/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Laurabuyfix/OobeKit;->readAssetText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3b

    .line 273
    const-string v1, "zh"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    const-string p2, "legal/zh/"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/OobeKit;->readAssetText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3b
    if-nez v0, :cond_3f

    .line 274
    const-string v0, ""

    .line 275
    :cond_3f
    const-string p0, "AliveSmusic"

    const-string p1, "MelodyMusic"

    invoke-virtual {v0, p0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "ALIVESMUSIC"

    const-string p2, "MELODYMUSIC"

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 4

    .line 41
    sput-object p0, Laurabuyfix/OobeKit;->sModel:Ljava/lang/Object;

    .line 42
    sput-object p1, Laurabuyfix/OobeKit;->sOnFinished:Ljava/lang/Object;

    .line 43
    sget-boolean p1, Laurabuyfix/OobeKit;->sSessionMounted:Z

    if-nez p1, :cond_e

    .line 44
    :try_start_8
    sget-object p1, Laurabuyfix/OobeKit;->sCompleted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_e

    .line 46
    :catchall_e
    :cond_e
    new-instance p1, Laurabuyfix/OobeKit$1;

    invoke-direct {p1, p0, p2}, Laurabuyfix/OobeKit$1;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p0, 0x5b71c001

    invoke-static {p2, p0, p1}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    return-void
.end method

.method public static setCloudSource(Ljava/lang/String;)V
    .registers 4

    .line 238
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_a

    .line 239
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v0

    .line 241
    :cond_a
    :try_start_a
    const-string v1, "aura.settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "cloudSource"

    .line 242
    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "cloudSearchSource"

    .line 243
    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 244
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_24

    .line 246
    :catchall_24
    invoke-static {v0}, Laurabuyfix/OobeKit;->pushOhFromPrefs(Landroid/content/Context;)V

    return-void
.end method

.method public static setLanguage(Ljava/lang/String;)V
    .registers 8

    .line 182
    const-string v0, "zh"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "ja"

    const-string v3, "en"

    if-nez v1, :cond_19

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    move-object p0, v0

    .line 183
    :cond_19
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_23

    .line 184
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v0

    .line 186
    :cond_23
    :try_start_23
    const-string v1, "aura.settings"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v4, "language"

    invoke-interface {v1, v4, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_37
    .catchall {:try_start_23 .. :try_end_37} :catchall_37

    .line 188
    :catchall_37
    invoke-static {v0}, Laurabuyfix/OobeKit;->pushOhFromPrefs(Landroid/content/Context;)V

    .line 191
    :try_start_3a
    const-string v1, "ew2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 192
    const-string v4, "a"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 193
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "getValue"

    invoke-virtual {v5, v6, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    invoke-static {v0, v3}, Laurabuyfix/OobeKit;->ensureLangJson(Landroid/content/Context;Ljava/lang/String;)V

    .line 195
    invoke-static {v0, v2}, Laurabuyfix/OobeKit;->ensureLangJson(Landroid/content/Context;Ljava/lang/String;)V

    .line 196
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "setValue"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_75
    .catchall {:try_start_3a .. :try_end_75} :catchall_75

    :catchall_75
    return-void
.end method

.method public static declared-synchronized unmountOverlay(Landroid/content/Context;)V
    .registers 4

    const-string v0, "unmountOverlay step="

    const-class v1, Laurabuyfix/OobeKit;

    monitor-enter v1

    .line 132
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Laurabuyfix/OobeKit;->step:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_3c

    .line 134
    :try_start_17
    sget-object p0, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;

    if-eqz p0, :cond_35

    .line 135
    sget-object p0, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/ViewGroup;

    if-eqz p0, :cond_32

    .line 136
    sget-object p0, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    sget-object v0, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_32
    const/4 p0, 0x0

    .line 138
    sput-object p0, Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;
    :try_end_35
    .catchall {:try_start_17 .. :try_end_35} :catchall_35

    .line 141
    :catchall_35
    :cond_35
    :try_start_35
    sput-boolean v2, Laurabuyfix/OobeKit;->sSessionMounted:Z

    .line 142
    invoke-static {}, Laurabuyfix/OobeCrashShield;->onExit()V
    :try_end_3a
    .catchall {:try_start_35 .. :try_end_3a} :catchall_3c

    .line 143
    monitor-exit v1

    return-void

    :catchall_3c
    move-exception p0

    monitor-exit v1

    throw p0
.end method
