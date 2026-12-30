.class public final Laurabuyfix/UpstreamHub;
.super Ljava/lang/Object;
.source "UpstreamHub.java"


# static fields
.field private static final GROUP_KEY:I = 0x4d55b719

.field private static final boolStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static defaultModifierObj:Ljava/lang/Object;

.field private static fH21ModDefault:Ljava/lang/reflect/Field;

.field private static final initialized:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static mH21B:Ljava/lang/reflect/Method;

.field private static mH21F:Ljava/lang/reflect/Method;

.field private static mH21K:Ljava/lang/reflect/Method;

.field private static final strStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/UpstreamHub;->boolStates:Ljava/util/Map;

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/UpstreamHub;->strStates:Ljava/util/Map;

    .line 21
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Laurabuyfix/UpstreamHub;->initialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 17
    invoke-static {p0}, Laurabuyfix/UpstreamHub;->renderInner(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    .line 17
    invoke-static {p0, p1}, Laurabuyfix/UpstreamHub;->refreshStrState(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-nez p0, :cond_3

    return-void

    .line 221
    :cond_3
    new-instance v0, Laurabuyfix/UpstreamHub$18;

    invoke-direct {v0, p4}, Laurabuyfix/UpstreamHub$18;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v4

    .line 227
    sget-object p4, Laurabuyfix/UpstreamHub;->mH21B:Ljava/lang/reflect/Method;

    const-string v0, ""

    if-eqz p2, :cond_14

    move-object v2, p2

    goto :goto_15

    :cond_14
    move-object v2, v0

    :goto_15
    if-eqz p3, :cond_19

    move-object v3, p3

    goto :goto_1a

    :cond_19
    move-object v3, v0

    :goto_1a
    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 p2, 0x10

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v5, 0x0

    move-object v1, p1

    move-object v6, p0

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p4, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-nez p1, :cond_1e

    .line 183
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\uff08\u5f53\u524d\u5e95\u5305\u672a\u547d\u4e2d\u8be5\u539f\u751f smali \u951a\u70b9\uff0c\u4e0d\u6e32\u67d3\u7a7a\u5f00\u5173\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Laurabuyfix/UpstreamHub$16;

    invoke-direct {p2}, Laurabuyfix/UpstreamHub$16;-><init>()V

    const-string p3, "\u672a\u547d\u4e2d"

    invoke-static {p0, p4, p1, p3, p2}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_1e
    move-object v0, p0

    move-object v1, p2

    move v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    .line 187
    invoke-static/range {v0 .. v5}, Laurabuyfix/UpstreamHub;->addToggle(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static addStrStateClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 248
    const-string v0, "\u6d45\u8272\u6781\u7b80"

    const-string v1, "\u6df1\u8272\u73bb\u7483"

    const-string v2, "\u7ecf\u5178\u6d77\u6e7e\u84dd"

    const-string v3, "\u4e0a\u6e38\u5468\u671f\u914d\u8272"

    const-string v4, "\u6697\u591c\u6781\u5149\u73bb\u7483"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 249
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "poster_template_mode"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v4, 0x5

    if-ltz v1, :cond_1e

    if-lt v1, v4, :cond_1f

    :cond_1e
    move v1, v3

    .line 251
    :cond_1f
    aget-object v1, v0, v1

    invoke-static {p1, v1}, Laurabuyfix/UpstreamHub;->getStrState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 253
    new-instance v1, Laurabuyfix/UpstreamHub$19;

    invoke-direct {v1, p1, v0, p2}, Laurabuyfix/UpstreamHub$19;-><init>(Ljava/lang/Object;[Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v8

    .line 264
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-ltz p2, :cond_3c

    if-lt p2, v4, :cond_3b

    goto :goto_3c

    :cond_3b
    move v3, p2

    .line 266
    :cond_3c
    :goto_3c
    aget-object p2, v0, v3

    .line 267
    invoke-static {p1, p2}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 268
    invoke-static {p1}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 269
    sget-object p2, Laurabuyfix/UpstreamHub;->mH21B:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 p1, 0x10

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v5, "\u542c\u6b4c\u6d77\u62a5\u6a21\u677f"

    const-string v6, "5 \u5957\u6a21\u677f\uff1a\u7ecf\u5178\u6d77\u6e7e\u84dd / \u4e0a\u6e38\u5468\u671f\u914d\u8272 / \u6697\u591c\u6781\u5149\u73bb\u7483 / \u6d45\u8272\u6781\u7b80 / \u6df1\u8272\u73bb\u7483\uff1b\u9884\u89c8\u9875\u53ef\u4e00\u952e\u5faa\u73af\u5207\u6362\u5e76\u52fe\u9009\u6a21\u5757"

    const/4 v9, 0x0

    move-object v10, p0

    filled-new-array/range {v5 .. v12}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p2, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static addStrStateStatus(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 273
    invoke-static {p1, p2}, Laurabuyfix/UpstreamHub;->getStrState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 274
    :try_start_4
    invoke-static {p1, p2}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_7

    .line 275
    :catchall_7
    invoke-static {p1}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 276
    new-instance p1, Laurabuyfix/UpstreamHub$20;

    invoke-direct {p1, p3}, Laurabuyfix/UpstreamHub$20;-><init>(Ljava/lang/Runnable;)V

    invoke-static {p1}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v3

    .line 282
    sget-object p1, Laurabuyfix/UpstreamHub;->mH21B:Ljava/lang/reflect/Method;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 p2, 0x10

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v0, "\u8fd0\u884c\u72b6\u6001"

    const-string v1, "\u70b9\u51fb\u5237\u65b0\u6216\u8fdb\u5165\u914d\u7f6e"

    const/4 v4, 0x0

    move-object v5, p0

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static addToggle(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-nez p0, :cond_3

    return-void

    .line 192
    :cond_3
    invoke-static {p1, p2}, Laurabuyfix/UpstreamHub;->getBoolState(Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v0

    .line 193
    invoke-static {v0, p2}, Laurabuyfix/UpstreamHub;->readBool(Ljava/lang/Object;Z)Z

    move-result p2

    .line 194
    new-instance v1, Laurabuyfix/UpstreamHub$17;

    invoke-direct {v1, v0, p1, p5}, Laurabuyfix/UpstreamHub$17;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v6

    .line 216
    sget-object p1, Laurabuyfix/UpstreamHub;->mH21F:Ljava/lang/reflect/Method;

    if-eqz p4, :cond_19

    goto :goto_1b

    :cond_19
    const-string p4, ""

    :goto_1b
    move-object v3, p4

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 p2, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object v2, p3

    move-object v7, p0

    filled-new-array/range {v2 .. v9}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static ensureMethods()V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    sget-object v0, Laurabuyfix/UpstreamHub;->mH21F:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_9

    sget-object v0, Laurabuyfix/UpstreamHub;->mH21B:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_9

    return-void

    .line 61
    :cond_9
    const-string v0, "h21"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 62
    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v5, "nc2"

    .line 63
    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v9, "yd2"

    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Class;

    move-result-object v1

    .line 62
    const-string v2, "f"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/UpstreamHub;->mH21F:Ljava/lang/reflect/Method;

    .line 64
    const-class v10, Ljava/lang/String;

    const-class v11, Ljava/lang/String;

    const-class v12, Ljava/lang/String;

    const-string v1, "lc2"

    .line 65
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    const-string v1, "xy2"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v14

    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v15

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v17, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v10 .. v17}, [Ljava/lang/Class;

    move-result-object v1

    .line 64
    const-string v2, "b"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/UpstreamHub;->mH21B:Ljava/lang/reflect/Method;

    return-void
.end method

.method private static getBoolState(Ljava/lang/String;Z)Ljava/lang/Object;
    .registers 6

    .line 164
    const-string v0, "ambient_master_switch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "ambient_follow_switch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "listenbrainz_enabled_mirror"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 v0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    .line 165
    :goto_1c
    const-string v1, "ambient_master_switch"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v1

    goto :goto_44

    .line 166
    :cond_29
    const-string v1, "ambient_follow_switch"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-static {}, Laurabuyfix/AmbientSynth;->isFollowPlayback()Z

    move-result v1

    goto :goto_44

    .line 167
    :cond_36
    const-string v1, "listenbrainz_enabled_mirror"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->enabled()Z

    move-result v1

    goto :goto_44

    :cond_43
    move v1, p1

    .line 168
    :goto_44
    sget-object v2, Laurabuyfix/UpstreamHub;->boolStates:Ljava/util/Map;

    monitor-enter v2

    .line 169
    :try_start_47
    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_4b
    .catchall {:try_start_47 .. :try_end_4b} :catchall_6c

    if-eqz v3, :cond_58

    if-eqz v0, :cond_56

    .line 170
    :try_start_4f
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v3, p0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_56
    .catchall {:try_start_4f .. :try_end_56} :catchall_56

    :catchall_56
    :cond_56
    :try_start_56
    monitor-exit v2

    return-object v3

    :cond_58
    if-eqz v0, :cond_5b

    goto :goto_5f

    .line 171
    :cond_5b
    invoke-static {p0, p1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v1

    :goto_5f
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 172
    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    monitor-exit v2

    return-object p1

    :catchall_6c
    move-exception p0

    .line 174
    monitor-exit v2
    :try_end_6e
    .catchall {:try_start_56 .. :try_end_6e} :catchall_6c

    throw p0
.end method

.method private static getStrState(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 231
    sget-object v0, Laurabuyfix/UpstreamHub;->strStates:Ljava/util/Map;

    monitor-enter v0

    .line 232
    :try_start_3
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 233
    monitor-exit v0

    return-object v1

    :cond_b
    if-eqz p1, :cond_e

    goto :goto_10

    .line 234
    :cond_e
    const-string p1, ""

    :goto_10
    invoke-static {p1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 235
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    monitor-exit v0

    return-object p1

    :catchall_19
    move-exception p0

    .line 237
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 4

    .line 32
    :try_start_0
    invoke-static {p0}, Laurabuyfix/ListenStatTracker;->start(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    :try_start_5
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_8

    :catchall_8
    :goto_8
    const/4 v0, 0x0

    .line 33
    :try_start_9
    sget-object v1, Laurabuyfix/UpstreamHub;->initialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_13

    return-void

    .line 34
    :cond_13
    invoke-static {p0}, Laurabuyfix/HubEnv;->init(Landroid/content/Context;)V

    .line 35
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    .line 36
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->start()V

    .line 37
    invoke-static {}, Laurabuyfix/SnapshotCache;->onColdStart()V

    .line 38
    invoke-static {}, Laurabuyfix/HubEnv;->topActivity()Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_2e

    .line 39
    invoke-static {p0}, Laurabuyfix/HighRefreshRate;->applyTo(Landroid/app/Activity;)V
    :try_end_28
    .catchall {:try_start_9 .. :try_end_28} :catchall_29

    goto :goto_2e

    .line 41
    :catchall_29
    :try_start_29
    sget-object p0, Laurabuyfix/UpstreamHub;->initialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_2e

    :catchall_2e
    :cond_2e
    :goto_2e
    return-void
.end method

.method private static posterKeyState()Ljava/lang/String;
    .registers 1

    .line 159
    const-string v0, "poster_tpl_short"

    return-object v0
.end method

.method private static readBool(Ljava/lang/Object;Z)Z
    .registers 3

    .line 178
    :try_start_0
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_e

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_e

    :catchall_e
    :cond_e
    return p1
.end method

.method private static refreshStrState(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 241
    sget-object v0, Laurabuyfix/UpstreamHub;->strStates:Ljava/util/Map;

    monitor-enter v0

    .line 242
    :try_start_3
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_e

    if-eqz p0, :cond_c

    .line 243
    :try_start_9
    invoke-static {p0, p1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_c

    .line 244
    :catchall_c
    :cond_c
    :try_start_c
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_e

    throw p0
.end method

.method private static renderInner(Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 69
    invoke-static {}, Laurabuyfix/UpstreamHub;->ensureMethods()V

    .line 71
    new-instance v0, Laurabuyfix/UpstreamHub$2;

    invoke-direct {v0}, Laurabuyfix/UpstreamHub$2;-><init>()V

    const-string v1, "\u4e0a\u6e38\u589e\u5f3a\u4e0e\u6df7\u97f3\u6269\u5c55"

    const-string v2, "\u7531 MelodyMusic \u6269\u5c55\u8bbe\u7f6e\u7edf\u4e00\u7ba1\u7406 \u00b7 \u70b9\u5404\u9879\u8fdb\u5165\u8be6\u7ec6\u914d\u7f6e"

    const-string v3, "15 \u9879\u5df2\u52a0\u8f7d"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 91
    sget-boolean v1, Laurabuyfix/PatchFlags;->AI_WORD_HOOK:Z

    const-string v5, "\u5df2\u6709\u539f\u751f\u9010\u5b57\u81ea\u52a8\u4fdd\u7559\uff1b\u65e0\u9010\u5b57\u501f\u66f2\u5e93\u8bcd\u8f74\uff08KRC/TTML\uff09+ \u4e2d/\u65e5/\u82f1\u5206\u8bcd\u5bf9\u9f50\uff0c\u5582\u5165\u539f\u751f\u6b4c\u8bcd\u6e32\u67d3"

    const/4 v6, 0x0

    const-string v2, "ai_word_lyrics_enabled"

    const/4 v3, 0x1

    const-string v4, "AI \u9010\u5b57\u6b4c\u8bcd\uff08#15\uff09"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 93
    const-string v4, "\u540e\u53f0\u8054\u7f51\u501f Kugou KRC \u4e0e AMLL TTML \u771f\u5b9e\u9010\u8bcd\u65f6\u95f4\u8f74\uff0c\u5931\u8d25\u81ea\u52a8\u7528\u672c\u5730\u5206\u8bcd\u515c\u5e95"

    const/4 v5, 0x0

    const-string v1, "ai_word_borrow_catalog"

    const/4 v2, 0x1

    const-string v3, "AI \u9010\u5b57\u66f2\u5e93\u501f\u8f74"

    invoke-static/range {v0 .. v5}, Laurabuyfix/UpstreamHub;->addToggle(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 94
    sget-boolean v1, Laurabuyfix/PatchFlags;->INTRO_HOOK:Z

    const-string v5, "\u524d\u594f \u22651.2 \u79d2\u65f6\u9996\u53e5\u524d\u663e\u793a\u547c\u5438\u5c0f\u70b9\u4e0e\u4ea4\u63a5\u8109\u51b2\uff0c\u5e73\u6ed1\u8fdb\u5165\u7b2c\u4e00\u884c"

    const-string v2, "intro_wait_dots"

    const/4 v3, 0x1

    const-string v4, "\u524d\u594f\u7b49\u5f85\u5c0f\u70b9\uff08#17\uff09"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 96
    sget-boolean v1, Laurabuyfix/PatchFlags;->SEAMLESS_DIM_HOOK:Z

    const-string v5, "\u5c55\u5f00\u4e0e\u8fd4\u56de\u5168\u7a0b\u4f7f\u7528\u540c\u4e00 smoothstep \u538b\u6697\u66f2\u7ebf\uff0c\u6d88\u9664\u8fd4\u56de\u7a81\u53d8"

    const-string v2, "seamless_dim_fix"

    const-string v4, "\u4e00\u955c\u5c55\u5f00\u7edf\u4e00\u538b\u6697\uff08#5\uff09"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "seamlessBackdropBlurScale"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Laurabuyfix/HubEnv;->prefFloat(Ljava/lang/String;F)F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Laurabuyfix/UpstreamHub$3;

    invoke-direct {v1}, Laurabuyfix/UpstreamHub$3;-><init>()V

    const-string v2, "\u4e00\u955c\u5c55\u5f00\u80cc\u666f\u6a21\u7cca\u500d\u7387"

    const-string v3, "\u8c03\u6574\u5c55\u5f00\u9875\u80cc\u666f\u6bdb\u73bb\u7483\u6a21\u7cca\u5f3a\u5ea6\uff080% \u5173\u95ed\u6a21\u7cca\uff09"

    invoke-static {p0, v2, v3, v0, v1}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 100
    sget-boolean v1, Laurabuyfix/PatchFlags;->CF_HOOK:Z

    const-string v5, "\u7529\u52a8\u963b\u5c3c .86\u2192.90\u3001\u5f39\u7c27\u521a\u5ea6 320\u2192380\u3001\u7529\u52a8\u901f\u5ea6 -4..4\uff0c\u624b\u611f\u66f4\u5229\u843d"

    const-string v2, "coverflow_plus_enabled"

    const/4 v3, 0x1

    const-string v4, "CoverFlow \u8fdb\u9636\u624b\u611f\uff08#4\uff09"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 101
    sget-boolean v1, Laurabuyfix/PatchFlags;->CF_HOOK:Z

    const-string v5, "\u53bb\u6389\u4e2d\u5fc3\u5361 1dp \u63cf\u8fb9\u3001\u52a0\u5927\u7eb5\u5411\u9634\u5f71\u7559\u767d\u3001shadowElevation 22\u219218"

    const-string v2, "coverflow_shadow_fix"

    const-string v4, "CoverFlow \u53bb\u63cf\u8fb9\u4e0e\u67d4\u548c\u6295\u5f71"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 102
    sget-boolean v1, Laurabuyfix/PatchFlags;->EDGE_FADE_HOOK:Z

    const-string v5, "\u7fbd\u5316\u5bbd\u5ea6 32dp\uff0calpha stops (.30/.62) \u955c\u50cf\u4f7f\u7528\u6b63\u5e8f positions \u907f\u514d\u6a2a\u5411 Brush \u5931\u6548"

    const-string v2, "home_edge_fade_fix"

    const-string v4, "\u9996\u9875\u5de6\u53f3\u7fbd\u5316\u5bf9\u79f0\u4f18\u5316\uff08#9\uff09"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 104
    sget-boolean v1, Laurabuyfix/PatchFlags;->HB_PAD_HOOK:Z

    const-string v5, "\u53bb\u6389\u79c1\u4eba FM \u5361\u7247\u5916\u5c42 18dp \u6a2a\u5411\u7559\u767d\uff0c\u6b4c\u8bcd\u4e0e\u63a8\u8350\u5217\u8868\u66f4\u7d27\u51d1"

    const-string v2, "heartbeat_full_bleed"

    const-string v4, "\u5fc3\u52a8\u9875\u79c1\u4eba FM \u6ee1\u5bbd\u6392\u7248\uff08#7\uff09"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 105
    new-instance v0, Laurabuyfix/UpstreamHub$4;

    invoke-direct {v0}, Laurabuyfix/UpstreamHub$4;-><init>()V

    const-string v1, "\u672c\u5730\u6536\u85cf\u67e5\u770b\uff08#7\uff09"

    const-string v2, "\u70b9\u51fb\u67e5\u770b\u5bbf\u4e3b FavLib \u672c\u5730\u6536\u85cf\u771f\u5b9e\u8ba1\u6570\u4e0e\u660e\u7ec6"

    const-string v7, "\u67e5\u770b"

    invoke-static {p0, v1, v2, v7, v0}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 108
    invoke-static {}, Laurabuyfix/UpstreamHub;->posterKeyState()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Laurabuyfix/UpstreamHub$5;

    invoke-direct {v1}, Laurabuyfix/UpstreamHub$5;-><init>()V

    invoke-static {p0, v0, v1}, Laurabuyfix/UpstreamHub;->addStrStateClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 110
    new-instance v5, Laurabuyfix/UpstreamHub$6;

    invoke-direct {v5}, Laurabuyfix/UpstreamHub$6;-><init>()V

    const-string v1, "high_refresh_rate_enabled"

    const/4 v2, 0x1

    const-string v3, "\u9ad8\u5237\u5e27\u7387\u8c03\u5ea6\uff08#28\uff09"

    const-string v4, "\u4e3a\u5f53\u524d Activity \u9009\u62e9\u6700\u9ad8\u5237\u65b0\u7387 Display.Mode\uff0c\u51b7\u542f\u52a8\u4e0e\u5207\u9875\u6301\u7eed\u751f\u6548"

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Laurabuyfix/UpstreamHub;->addToggle(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 117
    new-instance v0, Laurabuyfix/UpstreamHub$7;

    invoke-direct {v0}, Laurabuyfix/UpstreamHub$7;-><init>()V

    const-string v1, "\u672c\u5730\u66f2\u5e93\u5feb\u7167\u4e0e\u5143\u6570\u636e\u7f13\u5b58\uff08#28\uff09"

    const-string v2, "\u6309\u626b\u63cf\u7b7e\u540d\u4e0e\u4fee\u6539\u65f6\u95f4\u6307\u7eb9\u843d\u76d8\u5feb\u7167\uff1b128 \u6761 LRU \u7f13\u5b58"

    const-string v3, "\u4fdd\u5b58/\u7ba1\u7406"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 122
    sget-boolean v1, Laurabuyfix/PatchFlags;->KUGOU_HOOK:Z

    const-string v5, "\u6b4c\u540d\u4f18\u5148 name \u4e0d\u7528 remark\uff1b\u6536\u85cf\u6b4c\u5355\u81ea\u52a8\u5206\u9875\u8865\u6b4c\u66f2\uff1b\u661f\u6807\u522b\u540d\u9632\u56de\u5f39"

    const-string v2, "kugou_fix_enabled"

    const/4 v3, 0x1

    const-string v4, "\u9177\u72d7\u4e09\u4fee\u590d\uff08#8\uff09"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 123
    invoke-static {}, Laurabuyfix/KugouFix;->statusSummary()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Laurabuyfix/UpstreamHub$8;

    invoke-direct {v1}, Laurabuyfix/UpstreamHub$8;-><init>()V

    const-string v2, "kugou_fix_status"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/UpstreamHub;->addStrStateStatus(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 125
    new-instance v0, Laurabuyfix/UpstreamHub$9;

    invoke-direct {v0}, Laurabuyfix/UpstreamHub$9;-><init>()V

    const-string v1, "QQ \u97f3\u4e50\u6279\u91cf\u4e0b\u8f7d\uff08#11\uff09"

    const-string v2, "\u5b98\u65b9 vkey \u89e3\u6790 https \u6d41\u3001\u771f\u5b9e\u9b54\u6570\u6269\u5c55\u540d\u3001\u5c01\u9762 Referer \u4e0e\u5185\u5d4c\u5c01\u9762"

    const-string v3, "\u8fdb\u5165\u591a\u9009"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 128
    const-string v0, "qq_custom_api"

    const-string v1, ""

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10d

    const-string v0, "\u5df2\u81ea\u5b9a\u4e49"

    goto :goto_10f

    :cond_10d
    const-string v0, "\u5b98\u65b9 vkey"

    :goto_10f
    new-instance v1, Laurabuyfix/UpstreamHub$10;

    invoke-direct {v1}, Laurabuyfix/UpstreamHub$10;-><init>()V

    const-string v2, "\u81ea\u5b9a\u4e49 QQ \u89e3\u6790\u63a5\u53e3\uff08\u53ef\u9009\uff09"

    const-string v3, "\u7559\u7a7a\u5219\u4ec5\u7528\u5b98\u65b9 vkey\uff1b\u586b\u5165\u540e\u652f\u6301 {mid} \u5360\u4f4d\u7b26"

    invoke-static {p0, v2, v3, v0, v1}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 131
    new-instance v0, Laurabuyfix/UpstreamHub$11;

    invoke-direct {v0}, Laurabuyfix/UpstreamHub$11;-><init>()V

    const-string v1, "\u6279\u91cf\u8865\u5168\u6b4c\u66f2\u6807\u7b7e\uff08#12\uff09"

    const-string v2, "\u53ea\u8865\u7a7a\u767d\u5b57\u6bb5\uff0c\u652f\u6301 MP3 ID3 \u4e0e FLAC Vorbis/\u5c01\u9762\uff0c\u7cfb\u7edf\u6743\u9650\u8bf7\u6c42"

    const-string v3, "\u626b\u63cf"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 136
    sget-boolean v1, Laurabuyfix/PatchFlags;->MIX_GUARD_HOOK:Z

    const-string v5, "\u4ea4\u63a5\u540c\u683c\u5f0f\u65f6\u4e0d flush \u8f93\u51fa\u3001EOF \u4fdd\u6301\u6865\u63a5\u5757\u8fc7\u6e21\uff0c\u907f\u514d\u65ad\u97f3\u4e0e\u65e7\u6de1\u5165\u6b8b\u7559"

    const/4 v6, 0x0

    const-string v2, "mix_handoff_guard_v2"

    const/4 v3, 0x1

    const-string v4, "\u6df7\u97f3\u4ea4\u63a5\u4fdd\u62a4\u589e\u5f3a\uff08#27\uff09"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 137
    new-instance v0, Laurabuyfix/UpstreamHub$12;

    invoke-direct {v0}, Laurabuyfix/UpstreamHub$12;-><init>()V

    const-string v1, "\u539f\u751f\u91c7\u6837\u7387\u4fee\u6b63\u5e93\u72b6\u6001"

    const-string v2, "AuraPlayer libaura_audio_engine.so updateSampleRate \u4fee\u6b63\u6a21\u5757\u4fe1\u606f"

    invoke-static {p0, v1, v2, v7, v0}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 141
    new-instance v0, Laurabuyfix/UpstreamHub$13;

    invoke-direct {v0}, Laurabuyfix/UpstreamHub$13;-><init>()V

    const-string v1, "DSP \u4e0e\u539f\u751f\u91c7\u6837\u7387\u5f15\u64ce\uff08#27/#29\uff09"

    const-string v2, "\u539f\u751f C++ libaura_audio_engine.so \u5df2\u7f16\u8bd1\u542b updateSampleRate \u52a8\u6001\u91cd\u7b97"

    const-string v3, "\u8bf4\u660e"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 142
    sget-boolean v1, Laurabuyfix/PatchFlags;->COVER_SAMPLE_HOOK:Z

    const-string v5, "Bitmap.getPixels \u5206\u5757\u8bfb\u53d6\u66ff\u4ee3 4096 \u6b21 getPixel\uff0c\u91c7\u6837\u7ed3\u679c\u4e0e\u539f\u903b\u8f91\u9010\u50cf\u7d20\u4e00\u81f4"

    const-string v2, "cover_fast_sample"

    const/4 v3, 0x1

    const-string v4, "\u5c01\u9762\u53d6\u8272\u6279\u91cf\u91c7\u6837\u52a0\u901f\uff08#29\uff09"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHub;->addGatedToggle(Ljava/lang/Object;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 145
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->enabled()Z

    move-result v2

    const-string v4, "\u4ee4\u724c Keystore AES/GCM \u52a0\u5bc6\u5b58\u50a8\uff0c\u8fbe\u6807\u5355\u9996\u53d1\u540e\u5148\u53d1 playing_now\uff08\u4e0e\u4e0a\u6e38\u534f\u8bae\u503c\u4e00\u81f4\uff09\uff0c\u4e0d\u5f71\u54cd\u7f51\u6613\u4e0a\u62a5"

    const/4 v5, 0x0

    const-string v1, "listenbrainz_enabled_mirror"

    const-string v3, "ListenBrainz \u542c\u6b4c\u4e0a\u62a5\uff08#13\uff09"

    invoke-static/range {v0 .. v5}, Laurabuyfix/UpstreamHub;->addToggle(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 147
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->statusText()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Laurabuyfix/UpstreamHub$14;

    invoke-direct {v1}, Laurabuyfix/UpstreamHub$14;-><init>()V

    const-string v2, "listenbrainz_status"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/UpstreamHub;->addStrStateStatus(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 152
    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v2

    const-string v4, "\u9ed1\u80f6/\u7ec6\u96e8/\u58c1\u7089/\u6d77\u6d6a\u56db\u5c42\u7eaf\u4ee3\u7801\u5408\u6210\uff0c\u4e0d\u5360\u97f3\u9891\u7126\u70b9\uff0c\u6bcf\u6b21\u51b7\u542f\u52a8\u9ed8\u8ba4\u5173\u95ed"

    const-string v1, "ambient_master_switch"

    const-string v3, "\u4f34\u542c\u6c1b\u56f4\u73af\u5883\u58f0\uff08#21\uff09"

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Laurabuyfix/UpstreamHub;->addToggle(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 153
    invoke-static {}, Laurabuyfix/AmbientSynth;->isFollowPlayback()Z

    move-result v2

    const-string v4, "\u97f3\u4e50\u6682\u505c\u65f6\u4f34\u542c\u81ea\u52a8\u6de1\u505c\uff0c\u6062\u590d\u64ad\u653e\u65f6\u6de1\u5165"

    const-string v1, "ambient_follow_switch"

    const-string v3, "\u4f34\u542c\u8ddf\u968f\u97f3\u4e50\u542f\u505c"

    invoke-static/range {v0 .. v5}, Laurabuyfix/UpstreamHub;->addToggle(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 154
    new-instance v0, Laurabuyfix/UpstreamHub$15;

    invoke-direct {v0}, Laurabuyfix/UpstreamHub$15;-><init>()V

    const-string v1, "\u4f34\u542c\u6df7\u97f3\u53f0\u4e0e\u9884\u8bbe"

    const-string v2, "\u8c03\u8282\u56db\u5c42\u97f3\u91cf\u4e0e\u4e3b\u97f3\u91cf\uff0c\u4e00\u952e\u5207\u6362\u9ed1\u80f6\u5496\u5561\u9986/\u96e8\u591c\u4e66\u623f/\u51ac\u65e5\u58c1\u7089/\u6df1\u6d77\u6f6e\u6c50"

    const-string v3, "\u6253\u5f00"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHub;->addClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static renderSettings(Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 48
    :cond_3
    :try_start_3
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_b

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    goto :goto_f

    :cond_b
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    :goto_f
    invoke-static {v0}, Laurabuyfix/UpstreamHub;->init(Landroid/content/Context;)V

    .line 49
    new-instance v0, Laurabuyfix/UpstreamHub$1;

    invoke-direct {v0, p0}, Laurabuyfix/UpstreamHub$1;-><init>(Ljava/lang/Object;)V

    const v1, 0x4d55b719    # 2.24096656E8f

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1e

    goto :goto_22

    :catchall_1e
    move-exception p0

    .line 55
    :try_start_1f
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_22

    :catchall_22
    :goto_22
    return-void
.end method
