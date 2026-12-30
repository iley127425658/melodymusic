.class public final Laurabuyfix/SettingsModPatch;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/SettingsModPatch$Cd2Runner;,
        Laurabuyfix/SettingsModPatch$ItemBody;,
        Laurabuyfix/SettingsModPatch$Nc2Body;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SettingsModPatch"

.field private static cJ21:Ljava/lang/reflect/Constructor; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsCd2:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsJ21:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsLc2:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsNc2:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsXc2:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsYd2:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public static mDm2E:Ljava/lang/reflect/Method; = null

.field public static mH21C:Ljava/lang/reflect/Method; = null

.field public static mH21D:Ljava/lang/reflect/Method; = null

.field public static mH21F:Ljava/lang/reflect/Method; = null

.field private static mJv6A:Ljava/lang/reflect/Method; = null

.field private static mN74A0:Ljava/lang/reflect/Method; = null

.field private static mNc2B:Ljava/lang/reflect/Method; = null

.field public static mRg3M0:Ljava/lang/reflect/Method; = null

.field private static mSn7I:Ljava/lang/reflect/Method; = null

.field private static sAudioSt:Ljava/lang/Object; = null

.field private static sAudioStOwner:Ljava/lang/Object; = null

.field private static final sBoolCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static sCardReflTried:Z = false

.field private static volatile sHomeBool:Z = false

.field private static volatile sHomeNav:Ljava/lang/Object; = null

.field private static volatile sHomeSb6:Ljava/lang/Object; = null

.field private static sLastAudioToggleMs:J = 0x0L

.field private static sReflReady:Z = false

.field private static volatile sSavedHomeNav:Ljava/lang/Object; = null

.field private static volatile sShizukuOnly:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/SettingsModPatch;->sBoolCache:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Class;
    .registers 1

    .line 14
    sget-object v0, Laurabuyfix/SettingsModPatch;->clsYd2:Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/reflect/Method;
    .registers 1

    .line 14
    sget-object v0, Laurabuyfix/SettingsModPatch;->mNc2B:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$202(J)J
    .registers 2

    .line 14
    sput-wide p0, Laurabuyfix/SettingsModPatch;->sLastAudioToggleMs:J

    return-wide p0
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .registers 1

    .line 14
    invoke-static {}, Laurabuyfix/SettingsModPatch;->buildHomeIcon()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/reflect/Method;
    .registers 1

    .line 14
    sget-object v0, Laurabuyfix/SettingsModPatch;->mSn7I:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method public static addHomeAdvancedItem(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 347
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    if-nez p0, :cond_6

    return-void

    :cond_6
    if-eqz p1, :cond_15

    .line 349
    sget-object v0, Laurabuyfix/SettingsModPatch;->clsNc2:Ljava/lang/Class;

    if-eqz v0, :cond_15

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {p1}, Laurabuyfix/SettingsModPatch;->saveHomeNav(Ljava/lang/Object;)V

    .line 351
    :cond_15
    :try_start_15
    new-instance p1, Laurabuyfix/SettingsModPatch$3;

    invoke-direct {p1}, Laurabuyfix/SettingsModPatch$3;-><init>()V

    const v0, 0x6b511021

    invoke-static {v0, p1}, Laurabuyfix/SettingsModPatch;->makeJ21Obj(ILaurabuyfix/SettingsModPatch$ItemBody;)Ljava/lang/Object;

    move-result-object p1

    .line 377
    sget-object v0, Laurabuyfix/SettingsModPatch;->mSn7I:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_31

    .line 378
    new-instance v0, Laurabuyfix/SettingsModPatch$4;

    invoke-direct {v0, p1}, Laurabuyfix/SettingsModPatch$4;-><init>(Ljava/lang/Object;)V

    const p1, 0x6b511020

    invoke-static {p1, v0}, Laurabuyfix/SettingsModPatch;->makeJ21Obj(ILaurabuyfix/SettingsModPatch$ItemBody;)Ljava/lang/Object;

    move-result-object p1

    .line 396
    :cond_31
    const-string v0, "ab_home_advanced_entry_v2"

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Laurabuyfix/SettingsModPatch;->callRg3M0(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_37
    .catchall {:try_start_15 .. :try_end_37} :catchall_38

    goto :goto_4c

    :catchall_38
    move-exception p0

    .line 398
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "addHomeAdvancedItem: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4c
    return-void
.end method

.method private static buildHomeIcon()Ljava/lang/Object;
    .registers 8

    .line 403
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    const/4 v0, 0x0

    .line 405
    :try_start_4
    sget-object v1, Laurabuyfix/SettingsModPatch;->mN74A0:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_b0

    sget-object v1, Laurabuyfix/SettingsModPatch;->mJv6A:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_b0

    sget-object v1, Laurabuyfix/SettingsModPatch;->sHomeSb6:Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_b1

    if-nez v1, :cond_12

    goto/16 :goto_b0

    .line 407
    :cond_12
    :try_start_12
    const-string v1, "ql2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_22
    .catchall {:try_start_12 .. :try_end_22} :catchall_23

    goto :goto_24

    :catchall_23
    move-object v1, v0

    :goto_24
    if-nez v1, :cond_63

    .line 409
    :try_start_26
    const-string v1, "ge7"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 410
    const-string v2, "iv6"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 411
    const-string v3, "i"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 412
    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v2, v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const-string v2, "Settings"

    const-string v4, "bU/(@.Z.YFO^U1>K!Y#l!;!/G~R*W1K+!B5~{\'@?`hZbnr:~&/7)Y#E<ZsK+mD3!*~0!o0#P:%,L8Tjd\';&)&&(kH5G=HDP`H]\'/Q./\'+D]JUPlQ00<b]ug9{\'eJnU_ne]=(d<`:\'(F4T0Un:.f#*_tgp(<s;+9WUEy:pJ7R>&D2XTuRr~k\'B\'?dRgEjc&T@:.&#FJ_:Z-A?PP(%YE,+pRh!}P*\'{Ft,R!Q%(e(!FFq2PMJF>v4?fS;![E(hwa]9C%[b2~.Ip\'%~0!+a;6_cjD[,:oFJ?P)a76%~Y!si:qjroD.IXu~H&k6c|46{Rg38!5@U2!b!9I38-#D(vMJ@pb.z!!VZ^u::W,3v*>_G0:Y*,ZkF.1V~x;)7-pdg1!_!q0h7Pj#;f4lbuVrNQ^|4jX*jb-0c%-myk.d(%yPTzFT4EVA_PiW3#H7k+In[%&J8u0,8jr&~k!p9(<#6)ES&MC2:?(OMmi@55bZQY+v)vVaCr^h7{o1<<?0:y~c&e]:.Nx=%B56sz#8155WZ>m8i32zd8hP)N@cYuk;h52+vx:2!PS>k)/B#f-uykFr8Xx%PI.ksp%B!iygZTcLuM8Xux:NC,s(~I./t-+q9f%m8UJ|&zM0m\'P54#<D6D_2j88us}+wkRFS2KP<S-/6cVZPx#P*!_<_RH7pUo%:?Ghn+IMmi@5zrj#Y+<#wZ^ur~a%.LU^@5!V<S0=GKIWP[1%+71pXhn/>#E-~vYEz&LS^=BA9KYW/Z&F;-0v~=BHiJ}Q5bzQ-*2:ll7Mug8*vk*Fc(|<s>gIR4{W7wQE,~/&Y%q2\'v+l\'I,sl#-E}i@5/pGk?Mqg&!#-OhO%A!eyVZ.bY%j7{oqhCA7b\'Po9_RS2aP<(5MqgX**wiDC(YB?kd->#E-W`dt-8jr#"

    const/4 v5, 0x0

    .line 413
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0xff8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v2, v3, v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 415
    :cond_63
    sget-object v2, Laurabuyfix/SettingsModPatch;->mJv6A:Ljava/lang/reflect/Method;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_6d
    .catchall {:try_start_26 .. :try_end_6d} :catchall_b1

    const-wide/16 v2, 0x0

    .line 418
    :try_start_6f
    const-string v4, "aurabuyfix.SettingsPalette"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "iconColorJ"

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const-wide/32 v5, 0xd6d81

    .line 419
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 420
    instance-of v5, v4, Ljava/lang/Long;

    if-eqz v5, :cond_9a

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v2
    :try_end_9a
    .catchall {:try_start_6f .. :try_end_9a} :catchall_9a

    .line 422
    :catchall_9a
    :cond_9a
    :try_start_9a
    sget-object v4, Laurabuyfix/SettingsModPatch;->mN74A0:Ljava/lang/reflect/Method;

    sget-object v5, Laurabuyfix/SettingsModPatch;->sHomeSb6:Ljava/lang/Object;

    sget-boolean v6, Laurabuyfix/SettingsModPatch;->sHomeBool:Z

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v5, v6, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b0
    .catchall {:try_start_9a .. :try_end_b0} :catchall_b1

    :cond_b0
    :goto_b0
    return-object v0

    :catchall_b1
    move-exception v1

    .line 424
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buildHomeIcon err: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SettingsModPatch"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static callRg3M0(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    .line 91
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureHostRefl()V

    .line 92
    sget-object v0, Laurabuyfix/SettingsModPatch;->mRg3M0:Ljava/lang/reflect/Method;

    if-nez v0, :cond_8

    return-void

    .line 94
    :cond_8
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 95
    sget-object v0, Laurabuyfix/SettingsModPatch;->mRg3M0:Ljava/lang/reflect/Method;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_43

    .line 97
    :cond_21
    sget-object v0, Laurabuyfix/SettingsModPatch;->mRg3M0:Ljava/lang/reflect/Method;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_2f

    goto :goto_43

    :catchall_2f
    move-exception p0

    .line 100
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "callRg3M0: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_43
    return-void
.end method

.method public static clickRow(Ljava/lang/String;Ljava/lang/String;Laurabuyfix/CRef$Cb0;Ljava/lang/Object;)V
    .registers 6

    .line 565
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    .line 566
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21D:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_3e

    if-nez p3, :cond_a

    goto :goto_3e

    :cond_a
    if-eqz p0, :cond_11

    .line 567
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_12

    :cond_11
    const/4 v0, 0x1

    :goto_12
    mul-int/lit8 v0, v0, 0x1f

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_1c

    :cond_1b
    const/4 v1, 0x0

    :goto_1c
    add-int/2addr v0, v1

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    .line 569
    :try_start_21
    new-instance v1, Laurabuyfix/SettingsModPatch$9;

    invoke-direct {v1, p2, p0, p1, p3}, Laurabuyfix/SettingsModPatch$9;-><init>(Laurabuyfix/CRef$Cb0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p3, v0, v1}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_2a

    goto :goto_3e

    :catchall_2a
    move-exception p0

    .line 581
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "clickRow: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3e
    :goto_3e
    return-void
.end method

.method private static declared-synchronized ensureCardRefl()V
    .registers 10

    const-string v0, "icon refl miss: "

    const-string v1, "sn7.i miss: "

    const-string v2, "ensureCardRefl: "

    const-class v3, Laurabuyfix/SettingsModPatch;

    monitor-enter v3

    .line 435
    :try_start_9
    sget-boolean v4, Laurabuyfix/SettingsModPatch;->sCardReflTried:Z
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_e8

    if-eqz v4, :cond_f

    monitor-exit v3

    return-void

    :cond_f
    const/4 v4, 0x1

    .line 436
    :try_start_10
    sput-boolean v4, Laurabuyfix/SettingsModPatch;->sCardReflTried:Z

    .line 437
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureHostRefl()V
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_e8

    .line 439
    :try_start_15
    const-string v5, "j21"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Laurabuyfix/SettingsModPatch;->clsJ21:Ljava/lang/Class;

    .line 440
    const-string v5, "xc2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Laurabuyfix/SettingsModPatch;->clsXc2:Ljava/lang/Class;

    .line 441
    const-string v5, "lc2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Laurabuyfix/SettingsModPatch;->clsLc2:Ljava/lang/Class;

    .line 442
    const-string v5, "nc2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Laurabuyfix/SettingsModPatch;->clsNc2:Ljava/lang/Class;

    .line 443
    const-string v5, "yd2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Laurabuyfix/SettingsModPatch;->clsYd2:Ljava/lang/Class;

    .line 444
    sget-object v5, Laurabuyfix/SettingsModPatch;->clsJ21:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v8, Laurabuyfix/SettingsModPatch;->clsXc2:Ljava/lang/Class;

    filled-new-array {v6, v7, v8}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    sput-object v5, Laurabuyfix/SettingsModPatch;->cJ21:Ljava/lang/reflect/Constructor;

    .line 445
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V
    :try_end_52
    .catchall {:try_start_15 .. :try_end_52} :catchall_d4

    .line 447
    :try_start_52
    const-string v5, "sn7"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "i"

    sget-object v7, Laurabuyfix/SettingsModPatch;->clsJ21:Ljava/lang/Class;

    sget-object v8, Laurabuyfix/SettingsModPatch;->clsYd2:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v8, v9}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    sput-object v5, Laurabuyfix/SettingsModPatch;->mSn7I:Ljava/lang/reflect/Method;

    .line 448
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_6d
    .catchall {:try_start_52 .. :try_end_6d} :catchall_6e

    goto :goto_80

    :catchall_6e
    move-exception v5

    .line 449
    :try_start_6f
    const-string v6, "SettingsModPatch"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_80
    .catchall {:try_start_6f .. :try_end_80} :catchall_d4

    .line 451
    :goto_80
    :try_start_80
    const-string v1, "sb6"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 452
    const-string v5, "xy2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 453
    const-string v6, "n74"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "a0"

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v8, v5, v9}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v6, v7, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SettingsModPatch;->mN74A0:Ljava/lang/reflect/Method;

    .line 454
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 455
    const-string v1, "jv6"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v5, "a"

    const-string v6, "ge7"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SettingsModPatch;->mJv6A:Ljava/lang/reflect/Method;

    .line 456
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_c0
    .catchall {:try_start_80 .. :try_end_c0} :catchall_c1

    goto :goto_e6

    :catchall_c1
    move-exception v1

    .line 457
    :try_start_c2
    const-string v4, "SettingsModPatch"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d3
    .catchall {:try_start_c2 .. :try_end_d3} :catchall_d4

    goto :goto_e6

    :catchall_d4
    move-exception v0

    .line 459
    :try_start_d5
    const-string v1, "SettingsModPatch"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e6
    .catchall {:try_start_d5 .. :try_end_e6} :catchall_e8

    .line 461
    :goto_e6
    monitor-exit v3

    return-void

    :catchall_e8
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method public static ensureCardReflPublic()V
    .registers 0

    .line 432
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    return-void
.end method

.method public static declared-synchronized ensureHostRefl()V
    .registers 12

    const-class v0, Laurabuyfix/SettingsModPatch;

    monitor-enter v0

    .line 62
    :try_start_3
    sget-boolean v1, Laurabuyfix/SettingsModPatch;->sReflReady:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_16f

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    .line 64
    :try_start_a
    const-string v2, "h21"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_154

    .line 65
    :try_start_10
    const-string v3, "c"

    const-class v4, Ljava/lang/String;

    const-string v5, "cd2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "yd2"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SettingsModPatch;->mH21C:Ljava/lang/reflect/Method;
    :try_end_2c
    .catchall {:try_start_10 .. :try_end_2c} :catchall_2d

    goto :goto_35

    :catchall_2d
    move-exception v3

    :try_start_2e
    const-string v4, "SettingsModPatch"

    const-string v5, "h21.c miss"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_154

    .line 66
    :goto_35
    :try_start_35
    const-string v3, "d"

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v7, "bd2"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const-string v8, "lc2"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const-string v9, "yd2"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v4 .. v11}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SettingsModPatch;->mH21D:Ljava/lang/reflect/Method;
    :try_end_5d
    .catchall {:try_start_35 .. :try_end_5d} :catchall_5e

    goto :goto_66

    :catchall_5e
    move-exception v3

    :try_start_5f
    const-string v4, "SettingsModPatch"

    const-string v5, "h21.d miss"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_66
    .catchall {:try_start_5f .. :try_end_66} :catchall_154

    .line 67
    :goto_66
    :try_start_66
    const-string v3, "f"

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v8, "nc2"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const-string v9, "yd2"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v4 .. v11}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SettingsModPatch;->mH21F:Ljava/lang/reflect/Method;
    :try_end_8a
    .catchall {:try_start_66 .. :try_end_8a} :catchall_8b

    goto :goto_93

    :catchall_8b
    move-exception v2

    :try_start_8c
    const-string v3, "SettingsModPatch"

    const-string v4, "h21.f miss"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_93
    .catchall {:try_start_8c .. :try_end_93} :catchall_154

    .line 68
    :goto_93
    :try_start_93
    const-string v2, "dm2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "e"

    const-string v4, "i35"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "nc2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "yd2"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SettingsModPatch;->mDm2E:Ljava/lang/reflect/Method;
    :try_end_b9
    .catchall {:try_start_93 .. :try_end_b9} :catchall_ba

    goto :goto_c2

    :catchall_ba
    move-exception v2

    :try_start_bb
    const-string v3, "SettingsModPatch"

    const-string v4, "dm2.e miss"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c2
    .catchall {:try_start_bb .. :try_end_c2} :catchall_154

    .line 70
    :goto_c2
    :try_start_c2
    const-string v2, "rg3"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 71
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_cf
    if-ge v5, v3, :cond_120

    aget-object v6, v2, v5

    .line 72
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "m0"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_115

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x4

    if-ne v7, v8, :cond_115

    .line 73
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 74
    aget-object v8, v7, v4

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "rg3"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_115

    const/4 v8, 0x2

    aget-object v8, v7, v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "cd2"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_115

    const/4 v8, 0x3

    aget-object v7, v7, v8

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_115

    .line 75
    invoke-virtual {v6, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 76
    sput-object v6, Laurabuyfix/SettingsModPatch;->mRg3M0:Ljava/lang/reflect/Method;
    :try_end_114
    .catchall {:try_start_c2 .. :try_end_114} :catchall_118

    goto :goto_120

    :cond_115
    add-int/lit8 v5, v5, 0x1

    goto :goto_cf

    :catchall_118
    move-exception v2

    .line 81
    :try_start_119
    const-string v3, "SettingsModPatch"

    const-string v4, "rg3.m0 miss"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_120
    .catchall {:try_start_119 .. :try_end_120} :catchall_154

    .line 82
    :cond_120
    :goto_120
    :try_start_120
    const-string v2, "cd2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/SettingsModPatch;->clsCd2:Ljava/lang/Class;

    const-string v2, "nc2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/SettingsModPatch;->clsNc2:Ljava/lang/Class;

    const-string v2, "yd2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/SettingsModPatch;->clsYd2:Ljava/lang/Class;

    sget-object v2, Laurabuyfix/SettingsModPatch;->clsNc2:Ljava/lang/Class;

    const-string v3, "b"

    const-class v4, Ljava/lang/Object;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SettingsModPatch;->mNc2B:Ljava/lang/reflect/Method;
    :try_end_148
    .catchall {:try_start_120 .. :try_end_148} :catchall_149

    goto :goto_151

    :catchall_149
    move-exception v2

    :try_start_14a
    const-string v3, "SettingsModPatch"

    const-string v4, "nc2 miss"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    :goto_151
    sput-boolean v1, Laurabuyfix/SettingsModPatch;->sReflReady:Z
    :try_end_153
    .catchall {:try_start_14a .. :try_end_153} :catchall_154

    goto :goto_16d

    :catchall_154
    move-exception v2

    .line 85
    :try_start_155
    const-string v3, "SettingsModPatch"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ensureHostRefl: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    sput-boolean v1, Laurabuyfix/SettingsModPatch;->sReflReady:Z
    :try_end_16d
    .catchall {:try_start_155 .. :try_end_16d} :catchall_16f

    .line 88
    :goto_16d
    monitor-exit v0

    return-void

    :catchall_16f
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 678
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_23

    aget-object v2, p0, v1

    .line 679
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    array-length v3, v3

    if-ne v3, p2, :cond_20

    const/4 p0, 0x1

    .line 680
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_1f
    .catchall {:try_start_0 .. :try_end_1f} :catchall_23

    return-object v2

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :catchall_23
    :cond_23
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getSavedNav()Ljava/lang/Object;
    .registers 3

    .line 336
    sget-object v0, Laurabuyfix/SettingsModPatch;->sHomeNav:Ljava/lang/Object;

    if-eqz v0, :cond_7

    sget-object v0, Laurabuyfix/SettingsModPatch;->sHomeNav:Ljava/lang/Object;

    goto :goto_9

    :cond_7
    sget-object v0, Laurabuyfix/SettingsModPatch;->sSavedHomeNav:Ljava/lang/Object;

    :goto_9
    if-eqz v0, :cond_c

    return-object v0

    :cond_c
    const/4 v0, 0x0

    .line 339
    :try_start_d
    const-string v1, "aurabuyfix.SettingsNav"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "get"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_1d

    :catchall_1d
    return-object v0
.end method

.method public static groupCard(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 586
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    .line 587
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21C:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_35

    if-eqz p2, :cond_35

    if-nez p1, :cond_c

    goto :goto_35

    :cond_c
    if-eqz p0, :cond_13

    .line 588
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x1

    :goto_14
    const v1, 0x7fffffff

    and-int/2addr v0, v1

    .line 590
    :try_start_18
    new-instance v1, Laurabuyfix/SettingsModPatch$10;

    invoke-direct {v1, p0, p1, p2}, Laurabuyfix/SettingsModPatch$10;-><init>(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p2, v0, v1}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_21

    goto :goto_35

    :catchall_21
    move-exception p0

    .line 600
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "groupCard: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_35
    :goto_35
    return-void
.end method

.method private static hubPrefs()Landroid/content/SharedPreferences;
    .registers 4

    const/4 v0, 0x0

    .line 691
    :try_start_1
    const-string v1, "aurabuyfix.HubEnv"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 692
    const-string v2, "prefs"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Laurabuyfix/SettingsModPatch;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_17

    .line 693
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/SharedPreferences;
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_17

    return-object v1

    :catchall_17
    :cond_17
    return-object v0
.end method

.method public static isShizukuOnly()Z
    .registers 1

    .line 58
    sget-boolean v0, Laurabuyfix/SettingsModPatch;->sShizukuOnly:Z

    return v0
.end method

.method public static m0Kv2Other(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    .line 134
    sget-boolean v0, Laurabuyfix/SettingsModPatch;->sShizukuOnly:Z

    if-nez v0, :cond_7

    invoke-static {p0, p1, p2, p3}, Laurabuyfix/SettingsModPatch;->callRg3M0(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    :cond_7
    return-void
.end method

.method public static m0Shizuku(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    .line 138
    sget-boolean v0, Laurabuyfix/SettingsModPatch;->sShizukuOnly:Z

    if-eqz v0, :cond_7

    invoke-static {p0, p1, p2, p3}, Laurabuyfix/SettingsModPatch;->callRg3M0(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    :cond_7
    return-void
.end method

.method public static m0Skip(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 4

    return-void
.end method

.method public static makeCd2Proxy(Laurabuyfix/SettingsModPatch$Cd2Runner;)Ljava/lang/Object;
    .registers 4

    .line 105
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureHostRefl()V

    .line 106
    sget-object v0, Laurabuyfix/SettingsModPatch;->clsCd2:Ljava/lang/Class;

    if-eqz v0, :cond_1e

    if-nez p0, :cond_a

    goto :goto_1e

    .line 107
    :cond_a
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sget-object v1, Laurabuyfix/SettingsModPatch;->clsCd2:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Laurabuyfix/SettingsModPatch$1;

    invoke-direct {v2, p0}, Laurabuyfix/SettingsModPatch$1;-><init>(Laurabuyfix/SettingsModPatch$Cd2Runner;)V

    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1e
    :goto_1e
    const/4 p0, 0x0

    return-object p0
.end method

.method public static makeJ21Obj(ILaurabuyfix/SettingsModPatch$ItemBody;)Ljava/lang/Object;
    .registers 6

    .line 504
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    .line 505
    sget-object v0, Laurabuyfix/SettingsModPatch;->cJ21:Ljava/lang/reflect/Constructor;

    const/4 v1, 0x0

    if-eqz v0, :cond_45

    if-nez p1, :cond_b

    goto :goto_45

    .line 507
    :cond_b
    :try_start_b
    const-class v0, Laurabuyfix/SettingsModPatch;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sget-object v2, Laurabuyfix/SettingsModPatch;->clsCd2:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    new-instance v3, Laurabuyfix/SettingsModPatch$7;

    invoke-direct {v3, p1}, Laurabuyfix/SettingsModPatch$7;-><init>(Laurabuyfix/SettingsModPatch$ItemBody;)V

    invoke-static {v0, v2, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 527
    sget-object v0, Laurabuyfix/SettingsModPatch;->cJ21:Ljava/lang/reflect/Constructor;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p0, v2, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_30
    .catchall {:try_start_b .. :try_end_30} :catchall_31

    return-object p0

    :catchall_31
    move-exception p0

    .line 529
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "makeJ21Obj err: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_45
    :goto_45
    return-object v1
.end method

.method public static makeSafeLc2(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;
    .registers 4

    .line 486
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    .line 487
    sget-object v0, Laurabuyfix/SettingsModPatch;->clsLc2:Ljava/lang/Class;

    if-eqz v0, :cond_20

    if-nez p0, :cond_a

    goto :goto_20

    .line 488
    :cond_a
    const-class v0, Laurabuyfix/SettingsModPatch;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sget-object v1, Laurabuyfix/SettingsModPatch;->clsLc2:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Laurabuyfix/SettingsModPatch$6;

    invoke-direct {v2, p0}, Laurabuyfix/SettingsModPatch$6;-><init>(Laurabuyfix/CRef$Cb0;)V

    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_20
    :goto_20
    const/4 p0, 0x0

    return-object p0
.end method

.method public static makeSafeNc2(Laurabuyfix/SettingsModPatch$Nc2Body;)Ljava/lang/Object;
    .registers 4

    .line 464
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    .line 465
    sget-object v0, Laurabuyfix/SettingsModPatch;->clsNc2:Ljava/lang/Class;

    if-eqz v0, :cond_20

    if-nez p0, :cond_a

    goto :goto_20

    .line 466
    :cond_a
    const-class v0, Laurabuyfix/SettingsModPatch;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sget-object v1, Laurabuyfix/SettingsModPatch;->clsNc2:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Laurabuyfix/SettingsModPatch$5;

    invoke-direct {v2, p0}, Laurabuyfix/SettingsModPatch$5;-><init>(Laurabuyfix/SettingsModPatch$Nc2Body;)V

    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_20
    :goto_20
    const/4 p0, 0x0

    return-object p0
.end method

.method public static navigate(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 7

    .line 291
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureHostRefl()V

    .line 292
    sget-object v0, Laurabuyfix/SettingsModPatch;->mNc2B:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_87

    if-nez p1, :cond_b

    goto/16 :goto_87

    :cond_b
    const/4 v0, 0x4

    .line 293
    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 294
    aput-object p0, v1, v2

    .line 295
    sget-object p0, Laurabuyfix/SettingsModPatch;->sHomeNav:Ljava/lang/Object;

    const/4 v3, 0x1

    aput-object p0, v1, v3

    const/4 p0, 0x2

    .line 296
    sget-object v3, Laurabuyfix/SettingsModPatch;->sSavedHomeNav:Ljava/lang/Object;

    aput-object v3, v1, p0

    .line 298
    :try_start_1b
    const-string p0, "aurabuyfix.SettingsNav"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v3, "get"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-virtual {p0, v4, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const/4 v3, 0x3

    aput-object p0, v1, v3
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_2f

    :catchall_2f
    :goto_2f
    if-ge v2, v0, :cond_74

    .line 301
    aget-object p0, v1, v2

    if-nez p0, :cond_36

    goto :goto_71

    .line 303
    :cond_36
    sget-object v3, Laurabuyfix/SettingsModPatch;->clsNc2:Ljava/lang/Class;

    if-eqz v3, :cond_41

    invoke-virtual {v3, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41

    goto :goto_71

    .line 305
    :cond_41
    :try_start_41
    sget-object v3, Laurabuyfix/SettingsModPatch;->mNc2B:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    sput-object p0, Laurabuyfix/SettingsModPatch;->sHomeNav:Ljava/lang/Object;
    :try_end_4c
    .catchall {:try_start_41 .. :try_end_4c} :catchall_4d

    return-void

    .line 310
    :catchall_4d
    :try_start_4d
    const-string v3, "bd6"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 311
    sget-object v4, Laurabuyfix/SettingsModPatch;->mNc2B:Ljava/lang/reflect/Method;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    sput-object p0, Laurabuyfix/SettingsModPatch;->sHomeNav:Ljava/lang/Object;
    :try_end_70
    .catchall {:try_start_4d .. :try_end_70} :catchall_71

    return-void

    :catchall_71
    :goto_71
    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    .line 318
    :cond_74
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "navigate failed for route: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_87
    :goto_87
    return-void
.end method

.method private static readAudioEqState(Ljava/lang/Object;)[Z
    .registers 6

    const/4 v0, 0x2

    .line 260
    new-array v0, v0, [Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    const/4 v2, 0x1

    aput-boolean v1, v0, v2

    .line 262
    :try_start_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "f"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 263
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "i"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 264
    invoke-static {p0}, Laurabuyfix/SettingsModPatch;->stateValueOf(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_52

    .line 266
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "j"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0

    aput-boolean p0, v0, v1

    .line 267
    aput-boolean v2, v0, v2
    :try_end_3d
    .catchall {:try_start_9 .. :try_end_3d} :catchall_3e

    goto :goto_52

    :catchall_3e
    move-exception p0

    .line 270
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "readAudioEqState: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SettingsModPatch"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_52
    :goto_52
    return-object v0
.end method

.method public static readBoolPref(Ljava/lang/String;Z)Z
    .registers 5

    .line 606
    :try_start_0
    const-string v0, "aurabuyfix.HubEnv"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 607
    const-string v1, "prefBool"

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Laurabuyfix/SettingsModPatch;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 609
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 610
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_27

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    return p0

    .line 615
    :catchall_27
    :cond_27
    :try_start_27
    invoke-static {}, Laurabuyfix/SettingsModPatch;->hubPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 616
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_31
    .catchall {:try_start_27 .. :try_end_31} :catchall_32

    return p0

    :catchall_32
    :cond_32
    return p1
.end method

.method public static readIntPref(Ljava/lang/String;I)I
    .registers 5

    .line 642
    :try_start_0
    const-string v0, "aurabuyfix.HubEnv"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 643
    const-string v1, "prefInt"

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Laurabuyfix/SettingsModPatch;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 645
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 646
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_27

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    return p0

    .line 651
    :catchall_27
    :cond_27
    :try_start_27
    invoke-static {}, Laurabuyfix/SettingsModPatch;->hubPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 652
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_31
    .catchall {:try_start_27 .. :try_end_31} :catchall_32

    return p0

    :catchall_32
    :cond_32
    return p1
.end method

.method private static readPresetId(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 277
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "f"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 278
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "i"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 279
    invoke-static {p0}, Laurabuyfix/SettingsModPatch;->stateValueOf(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_35

    .line 281
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 282
    instance-of v0, p0, Ljava/lang/String;
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_35

    if-eqz v0, :cond_35

    return-object p0

    .line 286
    :catchall_35
    :cond_35
    const-string p0, ""

    return-object p0
.end method

.method public static renderMergedAudioSwitch(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;Ljava/lang/Object;II)V
    .registers 23

    move-object/from16 v1, p1

    move-object/from16 v4, p4

    .line 148
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureHostRefl()V

    .line 149
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21F:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_137

    if-eqz p5, :cond_137

    if-nez v4, :cond_11

    goto/16 :goto_137

    :cond_11
    const/4 v9, 0x0

    .line 152
    :try_start_12
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "j"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_12 .. :try_end_20} :catchall_22

    move-object v2, v0

    goto :goto_23

    :catchall_22
    move-object v2, v9

    .line 156
    :goto_23
    const-string v10, "SettingsModPatch"

    const/4 v3, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_75

    .line 158
    :try_start_29
    const-string v0, "dx1"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 159
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v6

    array-length v7, v6

    move v8, v5

    :goto_39
    if-ge v8, v7, :cond_75

    aget-object v11, v6, v8
    :try_end_3d
    .catchall {:try_start_29 .. :try_end_3d} :catchall_63

    .line 161
    :try_start_3d
    invoke-virtual {v11}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v12

    if-nez v12, :cond_51

    invoke-virtual {v11}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v12

    if-eqz v12, :cond_60

    .line 162
    :cond_51
    invoke-virtual {v11, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 163
    invoke-virtual {v11, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 164
    invoke-virtual {v0, v11}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v12
    :try_end_5c
    .catchall {:try_start_3d .. :try_end_5c} :catchall_60

    if-eqz v12, :cond_60

    move-object v2, v11

    goto :goto_75

    :catchall_60
    :cond_60
    add-int/lit8 v8, v8, 0x1

    goto :goto_39

    :catchall_63
    move-exception v0

    .line 169
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "dx1 scan field: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_75
    :goto_75
    move-object v0, v2

    .line 176
    const-string v2, ""

    if-eqz v0, :cond_8c

    .line 177
    invoke-static {v0}, Laurabuyfix/SettingsModPatch;->readAudioEqState(Ljava/lang/Object;)[Z

    move-result-object v6

    .line 178
    aget-boolean v6, v6, v5

    .line 179
    invoke-static {v0}, Laurabuyfix/SettingsModPatch;->readPresetId(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_87

    goto :goto_8e

    .line 180
    :cond_87
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_8e

    :cond_8c
    move/from16 v6, p2

    :goto_8e
    move-object v7, v2

    if-nez v6, :cond_9b

    .line 186
    const-string v2, "smart"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9a

    goto :goto_9b

    :cond_9a
    move v3, v5

    .line 188
    :cond_9b
    :goto_9b
    sget-object v2, Laurabuyfix/SettingsModPatch;->sAudioSt:Ljava/lang/Object;

    if-eqz v2, :cond_a6

    .line 189
    sget-object v5, Laurabuyfix/SettingsModPatch;->sAudioStOwner:Ljava/lang/Object;

    if-eq v5, v0, :cond_a4

    goto :goto_a6

    :catchall_a4
    :cond_a4
    :goto_a4
    move-object v8, v2

    goto :goto_b3

    .line 191
    :cond_a6
    :goto_a6
    :try_start_a6
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 192
    sput-object v2, Laurabuyfix/SettingsModPatch;->sAudioSt:Ljava/lang/Object;

    .line 193
    sput-object v0, Laurabuyfix/SettingsModPatch;->sAudioStOwner:Ljava/lang/Object;
    :try_end_b2
    .catchall {:try_start_a6 .. :try_end_b2} :catchall_a4

    goto :goto_a4

    :goto_b3
    if-eqz v8, :cond_e1

    .line 200
    :try_start_b5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    sget-wide v13, Laurabuyfix/SettingsModPatch;->sLastAudioToggleMs:J

    sub-long/2addr v11, v13

    const-wide/16 v13, 0x320

    cmp-long v2, v11, v13

    if-lez v2, :cond_d7

    .line 201
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v8}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d7

    .line 202
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v8, v2}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 205
    :cond_d7
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v8}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_e1
    .catchall {:try_start_b5 .. :try_end_e1} :catchall_e1

    :catchall_e1
    :cond_e1
    move v11, v3

    .line 212
    :try_start_e2
    new-instance v12, Laurabuyfix/SettingsModPatch$2;

    move-object v2, v12

    move v3, v6

    move-object/from16 v4, p4

    move-object v5, v0

    move-object v6, v7

    move-object v7, v8

    invoke-direct/range {v2 .. v7}, Laurabuyfix/SettingsModPatch$2;-><init>(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v12}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v1, :cond_104

    .line 236
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_104

    const-string v0, "\u667a\u80fd"

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_104

    move-object v2, v1

    goto :goto_107

    .line 238
    :cond_104
    const-string v0, "\u6839\u636e\u66f2\u98ce\u81ea\u52a8\u5339\u914d\u97f3\u6548\uff0c\u5e76\u8054\u52a8\u667a\u80fd\u8c03\u97f3\uff08\u667a\u80fd EQ\uff09"

    move-object v2, v0

    .line 239
    :goto_107
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21F:Ljava/lang/reflect/Method;

    const-string v1, "\u66f2\u98ce\u81ea\u52a8\u5339\u914d"

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    or-int/lit8 v6, p7, 0x8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v6, p5

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v9, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_124
    .catchall {:try_start_e2 .. :try_end_124} :catchall_125

    goto :goto_137

    :catchall_125
    move-exception v0

    .line 241
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "renderMergedAudioSwitch: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_137
    :goto_137
    return-void
.end method

.method public static saveHomeNav(Ljava/lang/Object;)V
    .registers 1

    if-eqz p0, :cond_6

    .line 330
    sput-object p0, Laurabuyfix/SettingsModPatch;->sSavedHomeNav:Ljava/lang/Object;

    .line 331
    sput-object p0, Laurabuyfix/SettingsModPatch;->sHomeNav:Ljava/lang/Object;

    :cond_6
    return-void
.end method

.method public static saveHomeTheme(Ljava/lang/Object;Z)V
    .registers 2

    if-eqz p0, :cond_6

    .line 323
    sput-object p0, Laurabuyfix/SettingsModPatch;->sHomeSb6:Ljava/lang/Object;

    .line 324
    sput-boolean p1, Laurabuyfix/SettingsModPatch;->sHomeBool:Z

    :cond_6
    return-void
.end method

.method public static setShizukuOnly(Z)V
    .registers 1

    .line 54
    sput-boolean p0, Laurabuyfix/SettingsModPatch;->sShizukuOnly:Z

    return-void
.end method

.method private static stateValueOf(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 247
    :try_start_0
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    :catchall_5
    const/4 v0, 0x0

    .line 251
    :try_start_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getValue"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 252
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 253
    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_6 .. :try_end_18} :catchall_19

    return-object p0

    :catchall_19
    return-object v0
.end method

.method public static toggleCustom(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/CRef$Cb1;)V
    .registers 13

    .line 541
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureCardRefl()V

    .line 542
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21F:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2d

    if-nez p0, :cond_a

    goto :goto_2d

    .line 544
    :cond_a
    :try_start_a
    new-instance v0, Laurabuyfix/SettingsModPatch$8;

    move-object v1, v0

    move-object v2, p5

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Laurabuyfix/SettingsModPatch$8;-><init>(Laurabuyfix/CRef$Cb1;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;)V

    invoke-static {p0, p1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_18
    .catchall {:try_start_a .. :try_end_18} :catchall_19

    goto :goto_2d

    :catchall_19
    move-exception p0

    .line 560
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "toggleCustom: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2d
    :goto_2d
    return-void
.end method

.method public static toggleRow(Ljava/lang/String;Ljava/lang/String;ZLaurabuyfix/CRef$Cb1;Ljava/lang/Object;)V
    .registers 13

    if-eqz p0, :cond_7

    .line 536
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x1

    :goto_8
    const v1, 0x7fffffff

    and-int v3, v0, v1

    move-object v2, p4

    move-object v4, p0

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    invoke-static/range {v2 .. v7}, Laurabuyfix/SettingsModPatch;->toggleCustom(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/CRef$Cb1;)V

    return-void
.end method

.method public static writeBoolPref(Ljava/lang/String;Z)V
    .registers 5

    .line 624
    :try_start_0
    const-string v0, "aurabuyfix.HubEnv"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 625
    const-string v1, "putBool"

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Laurabuyfix/SettingsModPatch;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 627
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    return-void

    .line 633
    :catchall_1c
    :cond_1c
    :try_start_1c
    invoke-static {}, Laurabuyfix/SettingsModPatch;->hubPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 634
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_2e

    goto :goto_42

    :catchall_2e
    move-exception p0

    .line 636
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "writeBoolPref: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    :goto_42
    return-void
.end method

.method public static writeIntPref(Ljava/lang/String;I)V
    .registers 5

    .line 660
    :try_start_0
    const-string v0, "aurabuyfix.HubEnv"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 661
    const-string v1, "putInt"

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Laurabuyfix/SettingsModPatch;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 663
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    return-void

    .line 669
    :catchall_1c
    :cond_1c
    :try_start_1c
    invoke-static {}, Laurabuyfix/SettingsModPatch;->hubPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 670
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_2e

    goto :goto_42

    :catchall_2e
    move-exception p0

    .line 672
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "writeIntPref: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SettingsModPatch"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    :goto_42
    return-void
.end method
