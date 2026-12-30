.class public final Laurabuyfix/MssSingBridge;
.super Ljava/lang/Object;
.source "MssSingBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/MssSingBridge$HermiteResampler;,
        Laurabuyfix/MssSingBridge$StreamState;
    }
.end annotation


# static fields
.field private static final CHUNK_FLOATS:I = 0x2000

.field private static final CHUNK_FRAMES:I = 0x1000

.field private static final DEFAULT_S:F = 0.5f

.field private static final FIFO_CAP_FRAMES:I = 0x8000

.field private static final KEY_STRENGTH:Ljava/lang/String; = "vocal_mix_strength2"

.field private static final PREFS:Ljava/lang/String; = "vocal_mix_tflite"

.field private static final RAMP_STEP:F = 0.7739985f

.field private static final STATES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Laurabuyfix/MssSingBridge$StreamState;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "MssSingBridge"

.field private static volatile sAppCtx:Landroid/content/Context;

.field private static sCloseM:Ljava/lang/reflect/Method;

.field private static volatile sEngine:Ljava/lang/Object;

.field private static sEngineCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sForceCpuOnly:Z

.field private static volatile sInternalSync:Z

.field private static volatile sLastLoadAttemptMs:J

.field private static volatile sLoadFailed:Z

.field private static sLoadModelM:Ljava/lang/reflect/Method;

.field private static volatile sLoading:Z

.field private static volatile sModel:Ljava/lang/Object;

.field private static sProcessM:Ljava/lang/reflect/Method;

.field private static sReflectReady:Z

.field private static sResetM:Ljava/lang/reflect/Method;

.field private static volatile sStrength:F

.field private static volatile sStrengthLoaded:Z

.field private static volatile sTargetEnabled:Z

.field private static volatile sTargetEnabledF:F

.field private static volatile sTargetRatio:F

.field private static volatile sTargetVocalWeight:F

.field private static volatile sUzRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static sVmInstField:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 51
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/MssSingBridge;->sUzRef:Ljava/lang/ref/WeakReference;

    const/high16 v0, 0x3f000000    # 0.5f

    .line 54
    sput v0, Laurabuyfix/MssSingBridge;->sStrength:F

    const/4 v0, 0x0

    .line 55
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sStrengthLoaded:Z

    const/4 v2, 0x0

    .line 56
    sput v2, Laurabuyfix/MssSingBridge;->sTargetEnabledF:F

    .line 57
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 58
    sput v2, Laurabuyfix/MssSingBridge;->sTargetRatio:F

    .line 59
    sput v2, Laurabuyfix/MssSingBridge;->sTargetVocalWeight:F

    .line 61
    sput-object v1, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    .line 62
    sput-object v1, Laurabuyfix/MssSingBridge;->sModel:Ljava/lang/Object;

    .line 63
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sLoading:Z

    .line 64
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sLoadFailed:Z

    .line 65
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sForceCpuOnly:Z

    const-wide/16 v1, 0x0

    .line 66
    sput-wide v1, Laurabuyfix/MssSingBridge;->sLastLoadAttemptMs:J

    .line 71
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sReflectReady:Z

    .line 73
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sInternalSync:Z

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/MssSingBridge;->STATES:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 41
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sForceCpuOnly:Z

    return v0
.end method

.method static synthetic access$200(Z)Z
    .locals 0

    .line 41
    invoke-static {p0}, Laurabuyfix/MssSingBridge;->tryLoadModel(Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$302(Z)Z
    .locals 0

    .line 41
    sput-boolean p0, Laurabuyfix/MssSingBridge;->sLoading:Z

    return p0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 41
    sput-boolean p0, Laurabuyfix/MssSingBridge;->sLoadFailed:Z

    return p0
.end method

.method static synthetic access$500(Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-static {p0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .line 41
    sput-boolean p0, Laurabuyfix/MssSingBridge;->sInternalSync:Z

    return p0
.end method

.method private static declared-synchronized applyStrengthInternal(FZ)V
    .locals 7

    const-class v0, Laurabuyfix/MssSingBridge;

    monitor-enter v0

    .line 260
    :try_start_0
    sget-object v1, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    invoke-static {v1}, Laurabuyfix/MssSingBridge;->ensureLoadedPrefs(Landroid/content/Context;)V

    .line 261
    sput p0, Laurabuyfix/MssSingBridge;->sStrength:F

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float v2, p0, v1

    .line 262
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    const v3, 0x3ca3d70a    # 0.02f

    cmpl-float v3, v2, v3

    const/4 v4, 0x0

    if-lez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v4

    .line 264
    :goto_0
    sput-boolean v3, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v3, :cond_1

    move v3, v6

    goto :goto_1

    :cond_1
    move v3, v5

    .line 265
    :goto_1
    sput v3, Laurabuyfix/MssSingBridge;->sTargetEnabledF:F

    sub-float v2, v6, v2

    .line 266
    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sput v2, Laurabuyfix/MssSingBridge;->sTargetRatio:F

    cmpg-float v1, p0, v1

    if-gez v1, :cond_2

    move v5, v6

    .line 267
    :cond_2
    sput v5, Laurabuyfix/MssSingBridge;->sTargetVocalWeight:F

    if-eqz p1, :cond_3

    .line 268
    sget-object p1, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_3

    .line 270
    :try_start_1
    sget-object p1, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    const-string v1, "vocal_mix_tflite"

    invoke-virtual {p1, v1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "vocal_mix_strength2"

    invoke-interface {p1, v1, p0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 273
    :catchall_0
    :cond_3
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static bind(Ljava/lang/Object;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 279
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/MssSingBridge;->sUzRef:Ljava/lang/ref/WeakReference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 280
    :catchall_0
    sget-object p0, Laurabuyfix/MssSingBridge;->sUzRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 282
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    sput-object p0, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 284
    :catchall_1
    :cond_0
    sget-object p0, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    invoke-static {p0}, Laurabuyfix/MssSingBridge;->ensureLoadedPrefs(Landroid/content/Context;)V

    :cond_1
    return-void
.end method

.method private static clamp01(F)F
    .locals 2

    .line 702
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 p0, 0x3f000000    # 0.5f

    return p0

    :cond_0
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_1

    :goto_0
    move p0, v0

    goto :goto_1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    return p0
.end method

.method private static diag(Ljava/lang/String;)V
    .locals 6

    .line 218
    :try_start_0
    sget-object v0, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 220
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "aura_sing_diag.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 221
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x9c40

    cmp-long v0, v2, v4

    if-lez v0, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 222
    :cond_2
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 224
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "MM-dd HH:mm:ss.SSS"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "UTF-8"

    .line 225
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 227
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 228
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method

.method private static dropEngineForCpu(Laurabuyfix/MssSingBridge$StreamState;Ljava/lang/String;)V
    .locals 3

    const-string v0, "drop engine -> cpu-only: "

    .line 576
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " backend="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    invoke-static {p1}, Laurabuyfix/MssSingBridge;->engineBackendName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 577
    :catchall_0
    sget-object p1, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 578
    sput-object v0, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    .line 579
    sput-object v0, Laurabuyfix/MssSingBridge;->sModel:Ljava/lang/Object;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 580
    sget-object v1, Laurabuyfix/MssSingBridge;->sCloseM:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    :try_start_1
    new-array v2, v0, [Ljava/lang/Object;

    .line 581
    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_0
    const/4 p1, 0x1

    .line 583
    sput-boolean p1, Laurabuyfix/MssSingBridge;->sForceCpuOnly:Z

    .line 584
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sLoadFailed:Z

    .line 585
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sLoading:Z

    .line 586
    :try_start_2
    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->zeroBlocks:I

    invoke-virtual {p0}, Laurabuyfix/MssSingBridge$StreamState;->clearBuffers()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 587
    :catchall_2
    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    return-void
.end method

.method private static emitFifoToBuf(Laurabuyfix/MssSingBridge$StreamState;Ljava/nio/ByteBuffer;IIII)V
    .locals 6

    .line 625
    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    .line 626
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const v1, 0xac44

    if-eq p3, v1, :cond_0

    int-to-double v1, p2

    const-wide v3, 0x40e5888000000000L    # 44100.0

    mul-double/2addr v1, v3

    int-to-double v3, p3

    div-double/2addr v1, v3

    .line 629
    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int p3, v1

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_0
    mul-int/lit8 p3, v0, 0x2

    .line 631
    new-array p3, p3, [F

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 633
    iget v3, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    if-lez v3, :cond_1

    mul-int/lit8 v3, v2, 0x2

    .line 634
    iget-object v4, p0, Laurabuyfix/MssSingBridge$StreamState;->fifo:[F

    iget v5, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    mul-int/lit8 v5, v5, 0x2

    aget v4, v4, v5

    aput v4, p3, v3

    add-int/lit8 v3, v3, 0x1

    .line 635
    iget-object v4, p0, Laurabuyfix/MssSingBridge$StreamState;->fifo:[F

    iget v5, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x1

    aget v4, v4, v5

    aput v4, p3, v3

    .line 636
    iget v3, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    add-int/lit8 v3, v3, 0x1

    const v4, 0x8000

    rem-int/2addr v3, v4

    iput v3, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    .line 637
    iget v3, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 642
    :cond_2
    iget-object v2, p0, Laurabuyfix/MssSingBridge$StreamState;->fromEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

    if-eqz v2, :cond_3

    if-lez v0, :cond_3

    .line 643
    iget-object p0, p0, Laurabuyfix/MssSingBridge$StreamState;->fromEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

    invoke-virtual {p0, p3, v0}, Laurabuyfix/MssSingBridge$HermiteResampler;->push([FI)[F

    move-result-object p0

    if-eqz p0, :cond_3

    .line 644
    array-length p3, p0

    div-int/lit8 v0, p3, 0x2

    move-object p3, p0

    :cond_3
    const/16 p0, 0x8

    const/4 v2, 0x4

    if-ne p4, v2, :cond_4

    move v3, p0

    goto :goto_1

    :cond_4
    move v3, v2

    :goto_1
    mul-int/2addr p2, v3

    .line 647
    invoke-static {p2, p5}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-ne p4, v2, :cond_5

    move p5, p0

    goto :goto_2

    :cond_5
    move p5, v2

    .line 648
    :goto_2
    div-int/2addr p2, p5

    if-le v0, p2, :cond_6

    move v0, p2

    :cond_6
    if-ne p4, v2, :cond_7

    goto :goto_3

    :cond_7
    move p0, v2

    :goto_3
    mul-int/2addr p0, v0

    if-gtz p0, :cond_8

    return-void

    .line 655
    :cond_8
    invoke-static {p1, p3, v0, p4}, Laurabuyfix/MssSingBridge;->writeFloats(Ljava/nio/ByteBuffer;[FII)V

    .line 657
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 658
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static engineBackendName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 5

    const-string v0, "?"

    .line 253
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getBackend"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    .line 254
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 255
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method private static ensureLoadedPrefs(Landroid/content/Context;)V
    .locals 4

    .line 111
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sStrengthLoaded:Z

    if-eqz v0, :cond_0

    return-void

    .line 112
    :cond_0
    const-class v0, Laurabuyfix/MssSingBridge;

    monitor-enter v0

    .line 113
    :try_start_0
    sget-boolean v1, Laurabuyfix/MssSingBridge;->sStrengthLoaded:Z

    if-eqz v1, :cond_1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    :cond_1
    if-eqz p0, :cond_2

    goto :goto_0

    .line 115
    :cond_2
    :try_start_1
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_3

    .line 117
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    const-string v1, "vocal_mix_tflite"

    const/4 v2, 0x0

    .line 118
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "vocal_mix_strength2"

    const/high16 v3, 0x3f000000    # 0.5f

    .line 119
    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0

    .line 120
    invoke-static {p0, v2}, Laurabuyfix/MssSingBridge;->applyStrengthInternal(FZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_3
    const/4 p0, 0x1

    .line 123
    :try_start_2
    sput-boolean p0, Laurabuyfix/MssSingBridge;->sStrengthLoaded:Z

    .line 124
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

.end method

.method private static ensureReflect()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 233
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sReflectReady:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "com.peace.nativeapp.vocalsep.VocalSepModels"

    .line 234
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "INSTANCE"

    .line 235
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/MssSingBridge;->sVmInstField:Ljava/lang/reflect/Field;

    .line 236
    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 237
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "loadModel"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    array-length v5, v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_1

    .line 238
    sput-object v4, Laurabuyfix/MssSingBridge;->sLoadModelM:Ljava/lang/reflect/Method;

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const-string v0, "com.peace.nativeapp.vocalsep.MssModel"

    .line 242
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "com.peace.nativeapp.vocalsep.MssEngine"

    .line 243
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 244
    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Laurabuyfix/MssSingBridge;->sEngineCtor:Ljava/lang/reflect/Constructor;

    .line 245
    const-class v0, [F

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v3}, [Ljava/lang/Class;

    move-result-object v0

    const-string v3, "process"

    invoke-virtual {v1, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/MssSingBridge;->sProcessM:Ljava/lang/reflect/Method;

    const-string v0, "reset"

    new-array v3, v2, [Ljava/lang/Class;

    .line 246
    invoke-virtual {v1, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/MssSingBridge;->sResetM:Ljava/lang/reflect/Method;

    :try_start_0
    const-string v0, "close"

    new-array v2, v2, [Ljava/lang/Class;

    .line 247
    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/MssSingBridge;->sCloseM:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x1

    .line 248
    sput-boolean v0, Laurabuyfix/MssSingBridge;->sReflectReady:Z

    return-void
.end method

.method private static fillDryMix(Laurabuyfix/MssSingBridge$StreamState;[F)V
    .locals 2

    .line 571
    iget-object p0, p0, Laurabuyfix/MssSingBridge$StreamState;->dryPrev:[F

    const/4 v0, 0x0

    const/16 v1, 0x2000

    invoke-static {p0, v0, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public static getBoundUz()Ljava/lang/Object;
    .locals 1

    .line 152
    sget-object v0, Laurabuyfix/MssSingBridge;->sUzRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static getStrength()F
    .locals 1

    .line 140
    sget-object v0, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/MssSingBridge;->ensureLoadedPrefs(Landroid/content/Context;)V

    .line 141
    sget v0, Laurabuyfix/MssSingBridge;->sStrength:F

    return v0
.end method

.method public static isEnabledNow()Z
    .locals 3

    .line 155
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 156
    :cond_0
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-nez v0, :cond_1

    sget v0, Laurabuyfix/MssSingBridge;->sTargetEnabledF:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public static onFeatureDisabled()V
    .locals 2

    const/high16 v0, 0x3f000000    # 0.5f

    const/4 v1, 0x1

    .line 336
    :try_start_0
    invoke-static {v0, v1}, Laurabuyfix/MssSingBridge;->applyStrengthInternal(FZ)V

    .line 337
    invoke-static {}, Laurabuyfix/MssSingBridge;->syncNativeState()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static onMasterToggle(Z)V
.locals 2

    invoke-static {p0}, Laurabuyfix/ModelIdleGuard;->onTargetChanged(Z)V

    if-nez p0, :omt_on

    const/high16 v0, 0x3f000000    # 0.5f

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/MssSingBridge;->applyStrengthInternal(FZ)V

    invoke-static {}, Laurabuyfix/MssSingBridge;->syncNativeState()V

    return-void

    :omt_on
    invoke-static {}, Laurabuyfix/MssSingBridge;->restoreStrengthIfNeutral()V

    sget-boolean v0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-eqz v0, :omt_preload

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/MssSingBridge;->applyStrengthInternal(FZ)V

    :omt_preload
    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    invoke-static {}, Laurabuyfix/MssSingBridge;->syncNativeState()V

    const-string v0, "MelodySing"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "master ON strength="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Laurabuyfix/MssSingBridge;->sStrength:F

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " targetEnabled="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

.end method

.method public static onNativeLevel(Ljava/lang/Object;F)V
.locals 3

    if-eqz p0, :cond_0

    invoke-static {p0}, Laurabuyfix/MssSingBridge;->bind(Ljava/lang/Object;)V

    :cond_0
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sInternalSync:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v0

    if-eqz v0, :cond_ret

    invoke-static {p1}, Laurabuyfix/MssSingBridge;->clamp01(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v0, v2, v0           # v0 = target strength (1 - 0.5*f)

    sub-float v1, v0, v1           # v1 = v0 - 0.5f

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2         # v1 = depth = |s - 0.5|*2

    const v2, 0x3d23d70a           # 0.04f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_ret           # depth < 0.04 -> ignore (don't turn separation off)

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/MssSingBridge;->applyStrengthInternal(FZ)V

    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    :cond_ret
    return-void

.end method

.method public static onNativeToggle(Ljava/lang/Object;Z)V
.locals 1

    if-eqz p0, :cond_0

    invoke-static {p0}, Laurabuyfix/MssSingBridge;->bind(Ljava/lang/Object;)V

    :cond_0
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sInternalSync:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v0

    if-eqz v0, :cond_ret

    if-eqz p1, :cond_ret

    sget-boolean v0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-nez v0, :cond_ret

    invoke-static {}, Laurabuyfix/MssSingBridge;->restoreStrengthIfNeutral()V

    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    :cond_ret
    return-void

.end method

.method public static onTrigger(Ljava/lang/Object;Z)V
    .locals 0

    if-eqz p0, :cond_0

    .line 301
    invoke-static {p0}, Laurabuyfix/MssSingBridge;->bind(Ljava/lang/Object;)V

    .line 302
    :cond_0
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 303
    sget-boolean p0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-eqz p0, :cond_2

    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    :cond_2
    return-void
.end method

.method public static onTriggerLoad()V
    .locals 0

    .line 330
    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    return-void
.end method

.method public static preloadModelAsync()V
    .locals 6

    .line 160
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 161
    :cond_0
    sget-object v0, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    if-nez v0, :cond_5

    sget-boolean v0, Laurabuyfix/MssSingBridge;->sLoading:Z

    if-eqz v0, :cond_1

    goto :goto_1

    .line 162
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 163
    sget-boolean v2, Laurabuyfix/MssSingBridge;->sLoadFailed:Z

    if-eqz v2, :cond_2

    sget-wide v2, Laurabuyfix/MssSingBridge;->sLastLoadAttemptMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    return-void

    .line 164
    :cond_2
    const-class v2, Laurabuyfix/MssSingBridge;

    monitor-enter v2

    .line 165
    :try_start_0
    sget-boolean v3, Laurabuyfix/MssSingBridge;->sLoading:Z

    if-nez v3, :cond_4

    sget-object v3, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x1

    .line 166
    sput-boolean v3, Laurabuyfix/MssSingBridge;->sLoading:Z

    .line 167
    sput-wide v0, Laurabuyfix/MssSingBridge;->sLastLoadAttemptMs:J

    .line 168
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 169
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/MssSingBridge$1;

    invoke-direct {v1}, Laurabuyfix/MssSingBridge$1;-><init>()V

    const-string v2, "MssSing-ModelLoad"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 181
    invoke-virtual {v0, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 182
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    .line 165
    :cond_4
    :goto_0
    :try_start_2
    monitor-exit v2

    return-void

    :catchall_1
    move-exception v0

    .line 168
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    :cond_5
    :goto_1
    return-void
.end method

.method public static process(Ljava/lang/Object;Ljava/nio/ByteBuffer;JIII)V
    .locals 1

    const-string v0, "process err: "

    .line 369
    :try_start_0
    invoke-static/range {p0 .. p6}, Laurabuyfix/MssSingBridge;->processInner(Ljava/lang/Object;Ljava/nio/ByteBuffer;JIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    :try_start_1
    const-string p3, "MssSingBridge"

    .line 372
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    const/4 p2, 0x0

    .line 375
    :try_start_2
    sget-object p3, Laurabuyfix/MssSingBridge;->STATES:Ljava/util/Map;

    monitor-enter p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :try_start_3
    invoke-interface {p3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Laurabuyfix/MssSingBridge$StreamState;

    monitor-exit p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_0

    .line 377
    :try_start_4
    iput p2, p0, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    .line 378
    invoke-virtual {p0}, Laurabuyfix/MssSingBridge$StreamState;->clearBuffers()V

    const/4 p3, 0x0

    .line 379
    iput p3, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    .line 380
    iput p3, p0, Laurabuyfix/MssSingBridge$StreamState;->aiMix:F
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_0

    :catchall_2
    move-exception p0

    .line 375
    :try_start_5
    monitor-exit p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 383
    :catchall_3
    :cond_0
    :goto_0
    :try_start_7
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :catchall_4
    :goto_1
    return-void
.end method

.method private static processInner(Ljava/lang/Object;Ljava/nio/ByteBuffer;JIII)V
    .locals 18

    move-object/from16 v0, p1

    move-wide/from16 v1, p2

    move/from16 v5, p4

    move/from16 v3, p5

    if-nez v0, :cond_0

    return-void

    .line 389
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v6

    .line 390
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    if-gtz v7, :cond_1

    return-void

    .line 392
    :cond_1
    sget-object v8, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    invoke-static {v8}, Laurabuyfix/MssSingBridge;->ensureLoadedPrefs(Landroid/content/Context;)V

    const/4 v8, 0x2

    if-ne v3, v8, :cond_f

    const/4 v9, 0x4

    if-eq v5, v8, :cond_2

    if-eq v5, v9, :cond_2

    goto/16 :goto_6

    :cond_2
    if-ne v5, v9, :cond_3

    goto :goto_0

    :cond_3
    move v9, v8

    :goto_0
    mul-int/2addr v9, v8

    .line 398
    div-int/2addr v7, v9

    if-gtz v7, :cond_4

    return-void

    :cond_4
    if-lez p6, :cond_5

    move/from16 v9, p6

    goto :goto_1

    :cond_5
    const v9, 0xac44

    .line 403
    :goto_1
    sget-object v10, Laurabuyfix/MssSingBridge;->STATES:Ljava/util/Map;

    monitor-enter v10

    :try_start_0
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSingBridge;->stateFor(Ljava/lang/Object;)Laurabuyfix/MssSingBridge$StreamState;

    move-result-object v11

    monitor-exit v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 404
    iget v10, v11, Laurabuyfix/MssSingBridge$StreamState;->procCalls:I

    if-nez v10, :cond_6

    .line 405
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "process sr="

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " enc="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " ch="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " frames="

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " enabled="

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    .line 407
    :cond_6
    iget v3, v11, Laurabuyfix/MssSingBridge$StreamState;->procCalls:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v11, Laurabuyfix/MssSingBridge$StreamState;->procCalls:I

    .line 410
    iget-wide v12, v11, Laurabuyfix/MssSingBridge$StreamState;->lastPosUs:J

    const-wide/high16 v14, -0x8000000000000000L

    cmp-long v3, v12, v14

    if-eqz v3, :cond_9

    .line 411
    iget v3, v11, Laurabuyfix/MssSingBridge$StreamState;->lastFrames:I

    int-to-double v12, v3

    const-wide v14, 0x412e848000000000L    # 1000000.0

    mul-double/2addr v12, v14

    iget v3, v11, Laurabuyfix/MssSingBridge$StreamState;->sr:I

    if-lez v3, :cond_7

    iget v3, v11, Laurabuyfix/MssSingBridge$StreamState;->sr:I

    goto :goto_2

    :cond_7
    const v3, 0xac44

    :goto_2
    int-to-double v14, v3

    div-double/2addr v12, v14

    double-to-long v12, v12

    .line 412
    iget-wide v14, v11, Laurabuyfix/MssSingBridge$StreamState;->lastPosUs:J

    sub-long v14, v1, v14

    const-wide/32 v16, -0x30d40

    cmp-long v3, v14, v16

    if-ltz v3, :cond_8

    const-wide/32 v16, 0x493e0

    add-long v12, v12, v16

    move/from16 v16, v9

    const-wide/32 v8, 0x61a80

    .line 413
    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    cmp-long v8, v14, v8

    if-lez v8, :cond_a

    goto :goto_3

    :cond_8
    move/from16 v16, v9

    .line 414
    :goto_3
    invoke-static {v11}, Laurabuyfix/MssSingBridge;->resetStream(Laurabuyfix/MssSingBridge$StreamState;)V

    goto :goto_4

    :cond_9
    move/from16 v16, v9

    .line 417
    :cond_a
    :goto_4
    iput-wide v1, v11, Laurabuyfix/MssSingBridge$StreamState;->lastPosUs:J

    .line 418
    iput v7, v11, Laurabuyfix/MssSingBridge$StreamState;->lastFrames:I

    .line 420
    sget-boolean v1, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-nez v1, :cond_b

    iget v1, v11, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    const v2, 0x3a03126f    # 5.0E-4f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_b

    .line 421
    invoke-virtual {v11}, Laurabuyfix/MssSingBridge$StreamState;->clearBuffers()V

    const/4 v0, 0x0

    .line 422
    iput v0, v11, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    .line 423
    sget v1, Laurabuyfix/MssSingBridge;->sTargetRatio:F

    iput v1, v11, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    .line 424
    sget v1, Laurabuyfix/MssSingBridge;->sTargetVocalWeight:F

    iput v1, v11, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    .line 425
    iput v0, v11, Laurabuyfix/MssSingBridge$StreamState;->aiMix:F

    return-void

    :cond_b
    mul-int/lit8 v1, v7, 0x2

    .line 431
    new-array v1, v1, [F

    .line 432
    invoke-static {v0, v1, v7, v5, v4}, Laurabuyfix/MssSingBridge;->readFloats(Ljava/nio/ByteBuffer;[FIII)V

    .line 433
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 436
    iget v2, v11, Laurabuyfix/MssSingBridge$StreamState;->sr:I

    move/from16 v8, v16

    if-eq v2, v8, :cond_e

    .line 437
    iput v8, v11, Laurabuyfix/MssSingBridge$StreamState;->sr:I

    const/4 v2, 0x0

    const v3, 0xac44

    if-eq v8, v3, :cond_c

    .line 438
    new-instance v4, Laurabuyfix/MssSingBridge$HermiteResampler;

    invoke-direct {v4, v8, v3}, Laurabuyfix/MssSingBridge$HermiteResampler;-><init>(II)V

    goto :goto_5

    :cond_c
    move-object v4, v2

    :goto_5
    iput-object v4, v11, Laurabuyfix/MssSingBridge$StreamState;->toEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

    if-eq v8, v3, :cond_d

    .line 439
    new-instance v2, Laurabuyfix/MssSingBridge$HermiteResampler;

    invoke-direct {v2, v3, v8}, Laurabuyfix/MssSingBridge$HermiteResampler;-><init>(II)V

    :cond_d
    iput-object v2, v11, Laurabuyfix/MssSingBridge$StreamState;->fromEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

    .line 442
    :cond_e
    invoke-static {v11, v1, v7}, Laurabuyfix/MssSingBridge;->separateIntoFifo(Laurabuyfix/MssSingBridge$StreamState;[FI)V

    move-object v1, v11

    move-object/from16 v2, p1

    move v3, v7

    move v4, v8

    move/from16 v5, p4

    .line 443
    invoke-static/range {v1 .. v6}, Laurabuyfix/MssSepGuard;->emitSafe(Laurabuyfix/MssSingBridge$StreamState;Ljava/nio/ByteBuffer;IIII)V

    return-void

    :catchall_0
    move-exception v0

    .line 403
    :try_start_1
    monitor-exit v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_f
    :goto_6
    return-void
.end method

.method private static pushFifo(Laurabuyfix/MssSingBridge$StreamState;[FI)V
    .locals 8

    if-gtz p2, :cond_0

    return-void

    :cond_0
    const v0, 0x8000

    .line 606
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 607
    iget v1, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    add-int/2addr v1, p2

    if-le v1, v0, :cond_1

    sub-int/2addr v1, v0

    .line 610
    iget v2, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    add-int/2addr v2, v1

    rem-int/2addr v2, v0

    iput v2, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    .line 611
    iget v2, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    sub-int/2addr v2, v1

    iput v2, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    .line 613
    :cond_1
    iget v1, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoHead:I

    iget v2, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    add-int/2addr v1, v2

    rem-int/2addr v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p2, :cond_3

    .line 615
    iget-object v4, p0, Laurabuyfix/MssSingBridge$StreamState;->fifo:[F

    mul-int/lit8 v5, v1, 0x2

    mul-int/lit8 v6, v3, 0x2

    aget v7, p1, v6

    aput v7, v4, v5

    .line 616
    iget-object v4, p0, Laurabuyfix/MssSingBridge$StreamState;->fifo:[F

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v6, 0x1

    aget v6, p1, v6

    aput v6, v4, v5

    add-int/lit8 v1, v1, 0x1

    if-lt v1, v0, :cond_2

    move v1, v2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 620
    :cond_3
    iget p1, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    add-int/2addr p1, p2

    iput p1, p0, Laurabuyfix/MssSingBridge$StreamState;->fifoFrames:I

    return-void
.end method

.method private static readFloats(Ljava/nio/ByteBuffer;[FIII)V
    .locals 3

    .line 663
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 665
    invoke-virtual {v0, p4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    mul-int/lit8 p2, p2, 0x2

    const/4 p0, 0x4

    const/4 p4, 0x0

    if-ne p3, p0, :cond_1

    .line 668
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p0

    .line 669
    array-length p2, p1

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->remaining()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, p1, p4, p2}, Ljava/nio/FloatBuffer;->get([FII)Ljava/nio/FloatBuffer;

    goto :goto_2

    .line 671
    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p0

    .line 672
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->remaining()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 673
    new-array p3, p2, [S

    .line 674
    invoke-virtual {p0, p3, p4, p2}, Ljava/nio/ShortBuffer;->get([SII)Ljava/nio/ShortBuffer;

    :goto_1
    if-ge p4, p2, :cond_2

    .line 675
    aget-short p0, p3, p4

    int-to-float p0, p0

    const/high16 v0, 0x47000000    # 32768.0f

    div-float/2addr p0, v0

    aput p0, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return-void
.end method

.method private static resetStream(Laurabuyfix/MssSingBridge$StreamState;)V
    .locals 3

    .line 447
    invoke-virtual {p0}, Laurabuyfix/MssSingBridge$StreamState;->clearBuffers()V

    .line 448
    sget-object v0, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 449
    sget-object v1, Laurabuyfix/MssSingBridge;->sResetM:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    :try_start_0
    new-array v2, v2, [Ljava/lang/Object;

    .line 450
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 452
    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    .line 453
    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->aiMix:F

    .line 454
    sget v0, Laurabuyfix/MssSingBridge;->sTargetRatio:F

    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    .line 455
    sget v0, Laurabuyfix/MssSingBridge;->sTargetVocalWeight:F

    iput v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    return-void
.end method

.method private static restoreStrengthIfNeutral()V
.locals 2

    invoke-static {}, Laurabuyfix/SingFxConfig;->resolveRestoreStrength()F

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/MssSingBridge;->applyStrengthInternal(FZ)V

    return-void

.end method

.method private static runEngineBlock(Laurabuyfix/MssSingBridge$StreamState;)V
    .locals 31

    .line 7
    move-object/from16 v1, p0

    const-string v2, "MssSingBridge"

    sget-object v0, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    const/16 v7, 0x1000

    const/16 v8, 0x2000

    const/4 v9, 0x0

    if-eqz v0, :cond_1b

    sget-boolean v0, Laurabuyfix/MssSingBridge;->sLoadFailed:Z

    if-eqz v0, :cond_0

    goto/16 :goto_8

    .line 24
    :cond_0
    new-array v10, v8, [F

    .line 26
    const/4 v11, 0x4

    const/4 v12, 0x3

    const/4 v13, 0x1

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    .line 27
    nop

    .line 28
    iget-object v0, v1, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    .line 29
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v9

    aput-object v16, v5, v13

    .line 30
    sget-object v0, Laurabuyfix/MssSingBridge;->sProcessM:Ljava/lang/reflect/Method;

    sget-object v6, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    invoke-virtual {v0, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 31
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    sub-long/2addr v5, v14

    .line 32
    check-cast v0, [[F

    .line 33
    aget-object v14, v0, v9

    .line 34
    aget-object v0, v0, v13

    .line 36
    if-eqz v0, :cond_15

    if-eqz v14, :cond_15

    array-length v15, v0

    if-lt v15, v8, :cond_15

    array-length v15, v14

    if-lt v15, v8, :cond_15

    .line 40
    nop

    .line 41
    nop

    .line 42
    const/4 v15, 0x0

    const/4 v3, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v8, :cond_7

    .line 43
    aget v4, v0, v7

    .line 44
    aget v9, v14, v7

    .line 45
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v17

    if-nez v17, :cond_6

    invoke-static {v4}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v17

    if-nez v17, :cond_6

    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v17

    if-nez v17, :cond_6

    invoke-static {v9}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v17

    if-eqz v17, :cond_1

    goto :goto_1

    .line 49
    :cond_1
    cmpg-float v17, v4, v15

    if-gez v17, :cond_2

    neg-float v4, v4

    .line 50
    :cond_2
    cmpg-float v17, v9, v15

    if-gez v17, :cond_3

    neg-float v9, v9

    .line 51
    :cond_3
    cmpl-float v17, v4, v3

    if-lez v17, :cond_4

    move v3, v4

    .line 52
    :cond_4
    cmpl-float v4, v9, v3

    if-lez v4, :cond_5

    move v3, v9

    .line 42
    :cond_5
    add-int/lit8 v7, v7, 0x1

    const/4 v9, 0x0

    goto :goto_0

    .line 46
    :cond_6
    :goto_1
    nop

    .line 47
    const/4 v4, 0x1

    goto :goto_2

    .line 42
    :cond_7
    const/4 v4, 0x0

    .line 55
    :goto_2
    if-eqz v4, :cond_a

    .line 56
    iget v0, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    add-int/2addr v0, v13

    iput v0, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "non-finite stems, block="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    iget v0, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    if-le v0, v12, :cond_8

    iget v0, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    rem-int/lit8 v0, v0, 0x64

    if-nez v0, :cond_9

    .line 59
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "non-finite stems block="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " errs="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    .line 61
    :cond_9
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->markZeroBlock(Ljava/lang/Object;)V

    .line 62
    invoke-static {v1, v10}, Laurabuyfix/MssSingBridge;->fillDryMix(Laurabuyfix/MssSingBridge$StreamState;[F)V

    .line 63
    iget v0, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    if-lt v0, v11, :cond_14

    .line 64
    const-string v0, "non-finite stems"

    invoke-static {v1, v0}, Laurabuyfix/MssSingBridge;->dropEngineForCpu(Laurabuyfix/MssSingBridge$StreamState;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 67
    :cond_a
    nop

    .line 68
    const/4 v4, 0x0

    const/4 v7, 0x0

    :goto_3
    if-ge v4, v8, :cond_d

    .line 69
    iget-object v9, v1, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    aget v9, v9, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 70
    cmpg-float v17, v9, v15

    if-gez v17, :cond_b

    neg-float v9, v9

    .line 71
    :cond_b
    cmpl-float v17, v9, v7

    if-lez v17, :cond_c

    move v7, v9

    .line 68
    :cond_c
    add-int/lit8 v4, v4, 0x8

    goto :goto_3

    .line 74
    :cond_d
    const v4, 0x358637bd    # 1.0E-6f

    const-string v9, " maxAbs="

    const-wide/16 v17, 0xfa

    const-wide/16 v19, 0x4

    cmpg-float v4, v3, v4

    if-gez v4, :cond_11

    .line 75
    :try_start_1
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->markZeroBlock(Ljava/lang/Object;)V

    .line 76
    iget-object v0, v1, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    const/4 v4, 0x0

    invoke-static {v0, v4, v10, v4, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 77
    const v0, 0x38d1b717    # 1.0E-4f

    cmpl-float v0, v7, v0

    if-lez v0, :cond_e

    .line 78
    iget v0, v1, Laurabuyfix/MssSingBridge$StreamState;->zeroBlocks:I

    add-int/2addr v0, v13

    iput v0, v1, Laurabuyfix/MssSingBridge$StreamState;->zeroBlocks:I

    .line 80
    :cond_e
    iget v0, v1, Laurabuyfix/MssSingBridge$StreamState;->zeroBlocks:I

    if-lt v0, v12, :cond_f

    .line 81
    const-string v0, "zero stems while input has energy"

    invoke-static {v1, v0}, Laurabuyfix/MssSingBridge;->dropEngineForCpu(Laurabuyfix/MssSingBridge$StreamState;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 82
    :cond_f
    iget-wide v4, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    cmp-long v0, v4, v19

    if-ltz v0, :cond_10

    iget-wide v4, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    rem-long v4, v4, v17

    const-wide/16 v14, 0x0

    cmp-long v0, v4, v14

    if-nez v0, :cond_14

    .line 83
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ZERO block="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " inMax="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " zeroBlocks="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v1, Laurabuyfix/MssSingBridge$StreamState;->zeroBlocks:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-static {v0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    .line 86
    goto/16 :goto_5

    .line 88
    :cond_11
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->markGoodBlock(Ljava/lang/Object;)V

    .line 89
    const/4 v4, 0x0

    iput v4, v1, Laurabuyfix/MssSingBridge$StreamState;->zeroBlocks:I

    .line 90
    iput v4, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    .line 92
    iget v4, v1, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    .line 93
    iget v7, v1, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    .line 94
    iget v15, v1, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    .line 95
    const/16 v11, 0x1000

    invoke-static {v1, v11}, Laurabuyfix/MssSingBridge;->stepRamps(Laurabuyfix/MssSingBridge$StreamState;I)V

    .line 96
    iget v11, v1, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    .line 97
    iget v12, v1, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    .line 98
    iget v13, v1, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    .line 100
    sub-float v21, v11, v4

    .line 101
    sub-float v22, v12, v7

    .line 102
    sub-float v23, v13, v15

    .line 103
    iget-object v8, v1, Laurabuyfix/MssSingBridge$StreamState;->dryPrev:[F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 105
    move-object/from16 v24, v2

    const/4 v2, 0x0

    :goto_4
    move/from16 v25, v11

    const/16 v11, 0x2000

    if-ge v2, v11, :cond_12

    .line 106
    int-to-float v11, v2

    const/high16 v26, 0x39000000

    mul-float v11, v11, v26

    .line 107
    mul-float v26, v21, v11

    add-float v26, v4, v26

    .line 108
    mul-float v27, v22, v11

    add-float v27, v7, v27

    .line 109
    mul-float v11, v11, v23

    add-float/2addr v11, v15

    .line 110
    :try_start_2
    aget v28, v0, v2

    const/high16 v29, 0x3f800000    # 1.0f

    sub-float v30, v29, v11

    mul-float v28, v28, v30

    aget v30, v14, v2

    mul-float v30, v30, v11

    add-float v28, v28, v30

    .line 111
    sub-float v11, v29, v26

    mul-float v28, v28, v11

    aget v11, v8, v2

    mul-float v11, v11, v26

    add-float v28, v28, v11

    mul-float v28, v28, v27

    aget v11, v8, v2

    sub-float v29, v29, v27

    mul-float v11, v11, v29

    add-float v28, v28, v11

    aput v28, v10, v2

    .line 105
    add-int/lit8 v2, v2, 0x1

    move/from16 v11, v25

    goto :goto_4

    .line 114
    :cond_12
    iget-wide v7, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    cmp-long v0, v7, v19

    if-ltz v0, :cond_13

    iget-wide v7, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    rem-long v7, v7, v17

    const-wide/16 v14, 0x0

    cmp-long v0, v7, v14

    if-nez v0, :cond_14

    .line 115
    :cond_13
    const-wide/32 v7, 0xf4240

    div-long/2addr v5, v7

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "block="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v7, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " infer_ms="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mix="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " vw="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " r="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, v25

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 117
    move-object/from16 v2, v24

    :try_start_3
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AI "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    .line 133
    :cond_14
    :goto_5
    goto :goto_7

    .line 122
    :catchall_0
    move-exception v0

    move-object/from16 v2, v24

    goto :goto_6

    .line 37
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v3, "bad stem len"

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 122
    :catchall_1
    move-exception v0

    .line 123
    :goto_6
    iget v3, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    .line 124
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "infer err: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    iget v2, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    const/4 v3, 0x3

    if-le v2, v3, :cond_16

    iget v2, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    rem-int/lit8 v2, v2, 0x64

    if-nez v2, :cond_17

    .line 126
    :cond_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "infer EXC block="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    .line 128
    :cond_17
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->markZeroBlock(Ljava/lang/Object;)V

    .line 129
    invoke-static {v1, v10}, Laurabuyfix/MssSingBridge;->fillDryMix(Laurabuyfix/MssSingBridge$StreamState;[F)V

    .line 130
    iget v0, v1, Laurabuyfix/MssSingBridge$StreamState;->inferErrors:I

    const/4 v2, 0x4

    if-lt v0, v2, :cond_18

    .line 131
    const-string v0, "infer exception"

    invoke-static {v1, v0}, Laurabuyfix/MssSingBridge;->dropEngineForCpu(Laurabuyfix/MssSingBridge$StreamState;Ljava/lang/String;)V

    .line 135
    :cond_18
    :goto_7
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->shouldPushFifo(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 136
    const/16 v2, 0x1000

    invoke-static {v1, v10, v2}, Laurabuyfix/MssSingBridge;->pushFifo(Laurabuyfix/MssSingBridge$StreamState;[FI)V

    .line 138
    :cond_19
    iget-object v0, v1, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    iget-object v2, v1, Laurabuyfix/MssSingBridge$StreamState;->dryPrev:[F

    const/16 v3, 0x2000

    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 139
    iput v4, v1, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    .line 140
    iget-wide v2, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    .line 141
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-eqz v0, :cond_1a

    .line 142
    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    .line 144
    :cond_1a
    return-void

    .line 8
    :cond_1b
    :goto_8
    const/16 v2, 0x2000

    new-array v0, v2, [F

    .line 9
    iget-object v3, v1, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    const/4 v4, 0x0

    invoke-static {v3, v4, v0, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 10
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->markZeroBlock(Ljava/lang/Object;)V

    .line 11
    const/16 v3, 0x1000

    invoke-static {v1, v0, v3}, Laurabuyfix/MssSingBridge;->pushFifo(Laurabuyfix/MssSingBridge$StreamState;[FI)V

    .line 12
    iget-object v0, v1, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    iget-object v3, v1, Laurabuyfix/MssSingBridge$StreamState;->dryPrev:[F

    invoke-static {v0, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 13
    iput v4, v1, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    .line 14
    iget-wide v2, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    .line 15
    iget-wide v2, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1c

    iget-wide v2, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    const-wide/16 v4, 0xc8

    rem-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1d

    .line 16
    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "block "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, v1, Laurabuyfix/MssSingBridge$StreamState;->blockCount:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " engine=null dry"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    .line 18
    :cond_1d
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-eqz v0, :cond_1e

    .line 19
    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    .line 21
    :cond_1e
    return-void
.end method



.method private static separateIntoFifo(Laurabuyfix/MssSingBridge$StreamState;[FI)V
    .locals 5

    .line 461
    iget-object v0, p0, Laurabuyfix/MssSingBridge$StreamState;->toEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

    if-eqz v0, :cond_1

    .line 462
    iget-object v0, p0, Laurabuyfix/MssSingBridge$StreamState;->toEngine:Laurabuyfix/MssSingBridge$HermiteResampler;

    invoke-virtual {v0, p1, p2}, Laurabuyfix/MssSingBridge$HermiteResampler;->push([FI)[F

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 465
    :cond_0
    array-length p2, p1

    div-int/lit8 p2, p2, 0x2

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x1000

    if-ge v0, p2, :cond_3

    .line 468
    iget v2, p0, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    if-lt v2, v1, :cond_2

    invoke-static {p0}, Laurabuyfix/MssSingBridge;->runEngineBlock(Laurabuyfix/MssSingBridge$StreamState;)V

    .line 469
    :cond_2
    iget v1, p0, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    mul-int/lit8 v1, v1, 0x2

    .line 470
    iget-object v2, p0, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    mul-int/lit8 v3, v0, 0x2

    aget v4, p1, v3

    aput v4, v2, v1

    .line 471
    iget-object v2, p0, Laurabuyfix/MssSingBridge$StreamState;->pending:[F

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v3, v3, 0x1

    aget v3, p1, v3

    aput v3, v2, v1

    .line 472
    iget v1, p0, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 474
    :cond_3
    iget p1, p0, Laurabuyfix/MssSingBridge$StreamState;->pendingFrames:I

    if-lt p1, v1, :cond_4

    invoke-static {p0}, Laurabuyfix/MssSingBridge;->runEngineBlock(Laurabuyfix/MssSingBridge$StreamState;)V

    :cond_4
    return-void
.end method

.method public static setStrength(F)V
    .locals 1

    .line 146
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    invoke-static {p0}, Laurabuyfix/MssSingBridge;->clamp01(F)F

    move-result p0

    const/4 v0, 0x1

    .line 148
    invoke-static {p0, v0}, Laurabuyfix/MssSingBridge;->applyStrengthInternal(FZ)V

    .line 149
    sget-boolean p0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-eqz p0, :cond_1

    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V

    :cond_1
    return-void
.end method

.method public static shouldProcess(Ljava/lang/Object;)Z
    .locals 3

    .line 290
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 291
    :cond_0
    sget-object v0, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/MssSingBridge;->ensureLoadedPrefs(Landroid/content/Context;)V

    .line 292
    sget-boolean v0, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    :cond_1
    if-eqz p0, :cond_2

    goto :goto_0

    .line 293
    :cond_2
    sget-object p0, Laurabuyfix/MssSingBridge;->sUzRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_3

    return v1

    .line 296
    :cond_3
    sget-object v0, Laurabuyfix/MssSingBridge;->STATES:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Laurabuyfix/MssSingBridge$StreamState;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_4

    .line 297
    iget p0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    const v0, 0x3b03126f    # 0.002f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_4

    move v1, v2

    :cond_4
    return v1

    :catchall_0
    move-exception p0

    .line 296
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static declared-synchronized stateFor(Ljava/lang/Object;)Laurabuyfix/MssSingBridge$StreamState;
    .locals 6

    const-class v0, Laurabuyfix/MssSingBridge;

    monitor-enter v0

    .line 128
    :try_start_0
    sget-object v1, Laurabuyfix/MssSingBridge;->STATES:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/MssSingBridge$StreamState;

    if-nez v2, :cond_0

    .line 130
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v3

    const/16 v4, 0x8

    if-lt v3, v4, :cond_cap_done

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    :cond_cap_done
    new-instance v2, Laurabuyfix/MssSingBridge$StreamState;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Laurabuyfix/MssSingBridge$StreamState;-><init>(Laurabuyfix/MssSingBridge$1;)V

    .line 131
    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    :cond_0
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static stepRamps(Laurabuyfix/MssSingBridge$StreamState;I)V
    .locals 2

    .line 591
    sget-boolean p1, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 592
    :goto_0
    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    cmpg-float v0, v0, p1

    sget v1, Laurabuyfix/SingFxConfig;->sRampStep:F

    if-gez v0, :cond_1

    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    add-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    goto :goto_1

    .line 593
    :cond_1
    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_2

    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    sub-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedMix:F

    .line 595
    :cond_2
    :goto_1
    sget p1, Laurabuyfix/MssSingBridge;->sTargetRatio:F

    .line 596
    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_3

    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    add-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    goto :goto_2

    .line 597
    :cond_3
    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_4

    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    sub-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedRatio:F

    .line 599
    :cond_4
    :goto_2
    sget p1, Laurabuyfix/MssSingBridge;->sTargetVocalWeight:F

    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_5

    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    add-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    goto :goto_3

    .line 601
    :cond_5
    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_6

    iget v0, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    sub-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Laurabuyfix/MssSingBridge$StreamState;->rampedVocalWeight:F

    :cond_6
    :goto_3
    return-void
.end method

.method public static syncNativeState()V
    .locals 5

    .line 343
    sget-object v0, Laurabuyfix/MssSingBridge;->sUzRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 345
    :cond_0
    sget-boolean v1, Laurabuyfix/MssSingBridge;->sTargetEnabled:Z

    .line 347
    sget v2, Laurabuyfix/MssSingBridge;->sStrength:F

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    sget v3, Laurabuyfix/MssSingBridge;->sStrength:F

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v2

    .line 348
    :cond_1
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Laurabuyfix/MssSingBridge$2;

    invoke-direct {v4, v1, v0, v3}, Laurabuyfix/MssSingBridge$2;-><init>(ZLjava/lang/Object;F)V

    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static tryLoadModel(Z)Z
    .locals 14

    const/4 p0, 0x1

    const-string v0, " backend="

    const-string v1, "MssSingBridge"

    const-string v2, "READY cpuOnly="

    const-string v3, "MSS TFLite engine READY cpuOnly="

    const-string v4, "loadModel returned NULL cpuOnly="

    const-string v5, "loadModel returned null cpuOnly="

    const-string v6, "loadModel begin cpuOnly="

    const/4 v7, 0x0

    .line 187
    :try_start_0
    sget-object v8, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    if-eqz v8, :cond_0

    sget-object v8, Laurabuyfix/MssSingBridge;->sAppCtx:Landroid/content/Context;

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v8

    :goto_0
    if-nez v8, :cond_1

    return v7

    .line 189
    :cond_1
    invoke-static {}, Laurabuyfix/MssSingBridge;->ensureReflect()V

    .line 190
    sget-object v9, Laurabuyfix/MssSingBridge;->sLoadModelM:Ljava/lang/reflect/Method;

    if-eqz v9, :cond_4

    sget-object v9, Laurabuyfix/MssSingBridge;->sVmInstField:Ljava/lang/reflect/Field;

    if-eqz v9, :cond_4

    sget-object v10, Laurabuyfix/MssSingBridge;->sEngineCtor:Ljava/lang/reflect/Constructor;

    if-nez v10, :cond_2

    goto/16 :goto_1

    :cond_2
    const/4 v10, 0x0

    .line 191
    invoke-virtual {v9, v10}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 192
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 193
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " availProc="

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v6

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    .line 194
    sget-object v6, Laurabuyfix/MssSingBridge;->sLoadModelM:Ljava/lang/reflect/Method;

    const/4 v12, 0x2

    new-array v12, v12, [Ljava/lang/Object;

    aput-object v8, v12, v7

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    const/4 v13, 0x1

    aput-object v8, v12, v13

    invoke-virtual {v6, v9, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, " ms="

    if-nez v6, :cond_3

    .line 196
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v10

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    return v7

    .line 200
    :cond_3
    sget-object v4, Laurabuyfix/MssSingBridge;->sEngineCtor:Ljava/lang/reflect/Constructor;

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 201
    sput-object v6, Laurabuyfix/MssSingBridge;->sModel:Ljava/lang/Object;

    .line 202
    sput-object v4, Laurabuyfix/MssSingBridge;->sEngine:Ljava/lang/Object;

    .line 203
    sput-boolean v7, Laurabuyfix/MssSingBridge;->sLoadFailed:Z

    .line 204
    invoke-static {v4}, Laurabuyfix/MssSingBridge;->engineBackendName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 205
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v10

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v13

    :cond_4
    :goto_1
    return v7

    :catchall_0
    move-exception v0

    .line 209
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "tryLoadModel err cpuOnly="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadModel EXC cpuOnly="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/MssSingBridge;->diag(Ljava/lang/String;)V

    return v7
.end method

.method private static writeFloats(Ljava/nio/ByteBuffer;[FII)V
    .locals 5

    .line 680
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 p0, 0x0

    .line 682
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    mul-int/lit8 p2, p2, 0x2

    const/4 v1, 0x4

    if-ne p3, v1, :cond_1

    .line 685
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p3

    .line 686
    array-length v0, p1

    invoke-virtual {p3}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 687
    invoke-virtual {p3, p1, p0, p2}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    goto :goto_3

    .line 689
    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p3

    .line 690
    array-length v0, p1

    invoke-virtual {p3}, Ljava/nio/ShortBuffer;->remaining()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 691
    new-array v0, p2, [S

    move v1, p0

    :goto_1
    if-ge v1, p2, :cond_4

    .line 693
    aget v2, p1, v1

    const/high16 v3, -0x40800000    # -1.0f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_2

    const/16 v2, -0x8000

    goto :goto_2

    :cond_2
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_3

    const/16 v2, 0x7fff

    goto :goto_2

    :cond_3
    const v3, 0x46fffe00    # 32767.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    :goto_2
    int-to-short v2, v2

    .line 695
    aput-short v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 697
    :cond_4
    invoke-virtual {p3, v0, p0, p2}, Ljava/nio/ShortBuffer;->put([SII)Ljava/nio/ShortBuffer;

    :goto_3
    return-void
.end method
