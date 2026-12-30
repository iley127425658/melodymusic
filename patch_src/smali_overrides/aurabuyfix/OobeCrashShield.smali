.class public final Laurabuyfix/OobeCrashShield;
.super Ljava/lang/Object;
.source "OobeCrashShield.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/OobeCrashShield$HandlerImpl;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "OobeCrashShield"

.field private static volatile sActive:Z = false

.field private static volatile sAppCtx:Landroid/content/Context; = null

.field private static volatile sExpireAt:J = 0x0L

.field private static sHandledTotal:I = 0x0

.field private static volatile sImpl:Ljava/lang/Thread$UncaughtExceptionHandler; = null

.field private static volatile sInstalled:Z = false

.field private static volatile sLogProc:Ljava/lang/Process; = null

.field private static volatile sLogStarted:Z = false

.field private static volatile sPrev:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private static sWinCount:I

.field private static sWinStart:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Z
    .registers 1

    .line 35
    sget-boolean v0, Laurabuyfix/OobeCrashShield;->sActive:Z

    return v0
.end method

.method static synthetic access$200()J
    .registers 2

    .line 35
    sget-wide v0, Laurabuyfix/OobeCrashShield;->sExpireAt:J

    return-wide v0
.end method

.method static synthetic access$300(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 2

    .line 35
    invoke-static {p0, p1}, Laurabuyfix/OobeCrashShield;->delegate(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$400(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 2

    .line 35
    invoke-static {p0, p1}, Laurabuyfix/OobeCrashShield;->handleGuarded(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$500()Landroid/app/Activity;
    .registers 1

    .line 35
    invoke-static {}, Laurabuyfix/OobeCrashShield;->topActivity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$602(Ljava/lang/Process;)Ljava/lang/Process;
    .registers 1

    .line 35
    sput-object p0, Laurabuyfix/OobeCrashShield;->sLogProc:Ljava/lang/Process;

    return-object p0
.end method

.method public static buildDiagnosticReport(Landroid/content/Context;)Ljava/lang/String;
    .registers 9

    .line 358
    const-string v0, "\n"

    const-string v1, "aura_crash_last.txt"

    const-string v2, "oobe_logcat.txt"

    const-string v3, "\n\n"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_10

    goto :goto_12

    .line 359
    :cond_10
    sget-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    :goto_12
    if-eqz p0, :cond_16

    .line 360
    sput-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    .line 361
    :cond_16
    const-string v5, "user tapped copyOobeDiagReport"

    const/4 v6, 0x0

    invoke-static {p0, v5, v6}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 363
    :try_start_1c
    invoke-static {p0, v2}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_25

    .line 364
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    .line 367
    :cond_25
    const-string v5, "=== 1. OOBE LIFECYCLE TRACE ===\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    const-string v5, "oobe_trace.txt"

    invoke-static {p0, v5}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    const/16 v7, 0x55f0

    invoke-static {v5, v7}, Laurabuyfix/OobeCrashShield;->readTail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    const-string v5, "=== 2. aura_crash_last.txt (Java uncaught stack) ===\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    invoke-static {p0, v1}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/OobeCrashShield;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    .line 372
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_57

    invoke-static {p0, v1}, Laurabuyfix/OobeCrashShield;->dirFileInternal(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/OobeCrashShield;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    .line 373
    :cond_57
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v7, 0x1f40

    if-le v1, v7, :cond_63

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    :cond_63
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    const-string v1, "=== 3. aura_oobe_recovered.txt (recovered callback errors) ===\n"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    const-string v1, "aura_oobe_recovered.txt"

    invoke-static {p0, v1}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/16 v5, 0x1388

    invoke-static {v1, v5}, Laurabuyfix/OobeCrashShield;->readTail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 378
    const-string v1, "=== 4. LOGCAT filtered (prev session & current) ===\n"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    const-string v1, "oobe_logcat_prev.txt"

    invoke-static {p0, v1}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/16 v3, 0x12c

    invoke-static {v1, v3}, Laurabuyfix/OobeCrashShield;->filterCrashLines(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v1

    .line 380
    invoke-static {p0, v2}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/16 v2, 0x190

    invoke-static {p0, v2}, Laurabuyfix/OobeCrashShield;->filterCrashLines(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    .line 381
    const-string v2, "-- prev session --\n"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x1770

    if-le v2, v3, :cond_b1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :cond_b1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    const-string v1, "-- current session --\n"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v7, :cond_cb

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v7

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_cb
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 385
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0xbb80

    if-le v0, v1, :cond_e7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_e7
    .catchall {:try_start_1c .. :try_end_e7} :catchall_e8

    :cond_e7
    return-object p0

    :catchall_e8
    move-exception p0

    .line 388
    const-string v0, "\n[build report error] "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 389
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static copyToClipboard(Landroid/content/Context;)V
    .registers 3

    .line 394
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/OobeCrashShield$4;

    invoke-direct {v1, p0}, Laurabuyfix/OobeCrashShield$4;-><init>(Landroid/content/Context;)V

    const-string p0, "oobe-copy-diag"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 411
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static ctxSafe()Landroid/content/Context;
    .registers 1

    .line 355
    sget-object v0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    return-object v0
.end method

.method private static delegate(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    .line 513
    sget-object v0, Laurabuyfix/OobeCrashShield;->sPrev:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_c

    .line 514
    sget-object v1, Laurabuyfix/OobeCrashShield;->sImpl:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eq v0, v1, :cond_c

    .line 515
    :try_start_8
    invoke-interface {v0, p0, p1}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_b

    :catchall_b
    return-void

    .line 518
    :cond_c
    :try_start_c
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_13

    :catchall_13
    const/16 p0, 0xa

    .line 519
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method private static dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 5

    if-eqz p0, :cond_3

    goto :goto_5

    .line 72
    :cond_3
    sget-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    :goto_5
    const/4 v0, 0x0

    if-eqz p0, :cond_28

    .line 75
    :try_start_8
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1d

    .line 77
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_17

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 78
    :cond_17
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1d

    return-object v2

    .line 81
    :catchall_1d
    :cond_1d
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_28

    .line 82
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_28
    return-object v0
.end method

.method private static dirFileInternal(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 3

    if-eqz p0, :cond_3

    goto :goto_5

    .line 88
    :cond_3
    sget-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    :goto_5
    if-eqz p0, :cond_13

    .line 90
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 91
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    :cond_13
    const/4 p0, 0x0

    return-object p0
.end method

.method private static filterCrashLines(Ljava/io/File;I)Ljava/lang/String;
    .registers 9

    .line 416
    const-string v0, "\n"

    const v1, 0x16e360

    :try_start_5
    invoke-static {p0, v1}, Laurabuyfix/OobeCrashShield;->readTail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    .line 417
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 418
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 419
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_15
    if-ge v4, v2, :cond_25

    aget-object v5, p0, v4

    .line 420
    invoke-static {v5}, Laurabuyfix/OobeCrashShield;->isCrashLine(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_22

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_22
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    .line 422
    :cond_25
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, p1

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 423
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 424
    :goto_33
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge p0, v2, :cond_48

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p0, p0, 0x1

    goto :goto_33

    .line 425
    :cond_48
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_4c
    .catchall {:try_start_5 .. :try_end_4c} :catchall_4d

    return-object p0

    .line 426
    :catchall_4d
    const-string p0, ""

    return-object p0
.end method

.method private static handleGuarded(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 15

    const-string v0, "uncaught_on_"

    .line 166
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SHIELD caught uncaught on thread="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "?"

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v2

    :goto_13
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v3, v1, v4}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 168
    :try_start_27
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_32

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    :cond_32
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Laurabuyfix/OobeCrashShield;->writeCrashLog(Ljava/lang/Throwable;Ljava/lang/String;)V
    :try_end_3c
    .catchall {:try_start_27 .. :try_end_3c} :catchall_3c

    .line 170
    :catchall_3c
    const-string v0, "OobeCrashShield"

    const-string v1, "Caught uncaught exception during OOBE"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz p0, :cond_121

    .line 172
    const-string v0, "main"

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_121

    .line 178
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 179
    sget-wide v5, Laurabuyfix/OobeCrashShield;->sWinStart:J

    sub-long v5, v0, v5

    const-wide/16 v7, 0x1388

    cmp-long v2, v5, v7

    const/4 v5, 0x0

    if-lez v2, :cond_64

    sput-wide v0, Laurabuyfix/OobeCrashShield;->sWinStart:J

    sput v5, Laurabuyfix/OobeCrashShield;->sWinCount:I

    .line 180
    :cond_64
    sget v0, Laurabuyfix/OobeCrashShield;->sWinCount:I

    add-int/2addr v0, v4

    sput v0, Laurabuyfix/OobeCrashShield;->sWinCount:I

    .line 181
    sget v1, Laurabuyfix/OobeCrashShield;->sHandledTotal:I

    add-int/2addr v1, v4

    sput v1, Laurabuyfix/OobeCrashShield;->sHandledTotal:I

    const/4 v2, 0x4

    if-gt v0, v2, :cond_11d

    const/4 v0, 0x6

    if-le v1, v0, :cond_76

    goto/16 :goto_11d

    .line 188
    :cond_76
    :try_start_76
    sput-boolean v5, Laurabuyfix/OobeCrashShield;->sActive:Z
    :try_end_78
    .catchall {:try_start_76 .. :try_end_78} :catchall_d0

    .line 190
    :try_start_78
    const-string p0, "aurabuyfix.OobeKit"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 191
    const-string p1, "step"

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 192
    invoke-virtual {p1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 193
    invoke-virtual {p1, v3, v5}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 194
    const-string p1, "unmountOverlay"

    const-class v1, Landroid/content/Context;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 195
    sget-object p1, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9f
    .catchall {:try_start_78 .. :try_end_9f} :catchall_9f

    .line 198
    :catchall_9f
    :try_start_9f
    sget-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    if-eqz p0, :cond_a6

    sget-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    goto :goto_aa

    :cond_a6
    invoke-static {}, Laurabuyfix/OobeCrashShield;->resolveAppContext()Landroid/content/Context;

    move-result-object p0
    :try_end_aa
    .catchall {:try_start_9f .. :try_end_aa} :catchall_d0

    :goto_aa
    if-eqz p0, :cond_bf

    .line 201
    :try_start_ac
    const-string p1, "oobe"

    invoke-virtual {p0, p1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 202
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "completed"

    invoke-interface {p0, p1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_bf
    .catchall {:try_start_ac .. :try_end_bf} :catchall_bf

    .line 207
    :catchall_bf
    :cond_bf
    :try_start_bf
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 208
    new-instance p1, Laurabuyfix/OobeCrashShield$1;

    invoke-direct {p1}, Laurabuyfix/OobeCrashShield$1;-><init>()V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_d0
    .catchall {:try_start_bf .. :try_end_d0} :catchall_d0

    .line 223
    :catchall_d0
    :cond_d0
    :goto_d0
    :try_start_d0
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_d3
    .catchall {:try_start_d0 .. :try_end_d3} :catchall_d4

    goto :goto_d0

    :catchall_d4
    move-exception p0

    .line 226
    :try_start_d5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 227
    sget-wide v11, Laurabuyfix/OobeCrashShield;->sWinStart:J

    sub-long v11, v9, v11

    cmp-long p1, v11, v7

    if-lez p1, :cond_e5

    sput-wide v9, Laurabuyfix/OobeCrashShield;->sWinStart:J

    sput v5, Laurabuyfix/OobeCrashShield;->sWinCount:I

    .line 228
    :cond_e5
    sget p1, Laurabuyfix/OobeCrashShield;->sWinCount:I

    add-int/2addr p1, v4

    sput p1, Laurabuyfix/OobeCrashShield;->sWinCount:I

    .line 229
    sget p1, Laurabuyfix/OobeCrashShield;->sHandledTotal:I

    add-int/2addr p1, v4

    sput p1, Laurabuyfix/OobeCrashShield;->sHandledTotal:I

    .line 230
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "main_loop_catch_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Laurabuyfix/OobeCrashShield;->sHandledTotal:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/OobeCrashShield;->writeCrashLog(Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 231
    sget p1, Laurabuyfix/OobeCrashShield;->sWinCount:I

    if-gt p1, v2, :cond_10d

    sget p1, Laurabuyfix/OobeCrashShield;->sHandledTotal:I

    if-le p1, v0, :cond_d0

    .line 232
    :cond_10d
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-static {p1, p0}, Laurabuyfix/OobeCrashShield;->delegate(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_114
    .catchall {:try_start_d5 .. :try_end_114} :catchall_115

    return-void

    .line 236
    :catchall_115
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-static {p1, p0}, Laurabuyfix/OobeCrashShield;->delegate(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void

    .line 183
    :cond_11d
    :goto_11d
    invoke-static {p0, p1}, Laurabuyfix/OobeCrashShield;->delegate(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void

    .line 174
    :cond_121
    invoke-static {p0, p1}, Laurabuyfix/OobeCrashShield;->delegate(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static headerLine(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 467
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 468
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=== OobeCrashShield "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " at "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " (SDK "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ") ===\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized installIfNeeded()V
    .registers 4

    const-class v0, Laurabuyfix/OobeCrashShield;

    monitor-enter v0

    .line 136
    :try_start_3
    sget-boolean v1, Laurabuyfix/OobeCrashShield;->sInstalled:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_2b

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 137
    :cond_9
    :try_start_9
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    sput-object v1, Laurabuyfix/OobeCrashShield;->sPrev:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 138
    sget-object v1, Laurabuyfix/OobeCrashShield;->sImpl:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-nez v1, :cond_1b

    new-instance v1, Laurabuyfix/OobeCrashShield$HandlerImpl;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Laurabuyfix/OobeCrashShield$HandlerImpl;-><init>(Laurabuyfix/OobeCrashShield$1;)V

    sput-object v1, Laurabuyfix/OobeCrashShield;->sImpl:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 139
    :cond_1b
    sget-object v1, Laurabuyfix/OobeCrashShield;->sImpl:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    const/4 v1, 0x1

    .line 140
    sput-boolean v1, Laurabuyfix/OobeCrashShield;->sInstalled:Z

    .line 141
    const-string v1, "OobeCrashShield"

    const-string v2, "OOBE crash shield installed"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2a
    .catchall {:try_start_9 .. :try_end_2a} :catchall_2b

    goto :goto_33

    :catchall_2b
    move-exception v1

    .line 143
    :try_start_2c
    const-string v2, "OobeCrashShield"

    const-string v3, "install failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_35

    .line 145
    :goto_33
    monitor-exit v0

    return-void

    :catchall_35
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static isCrashLine(Ljava/lang/String;)Z
    .registers 2

    .line 430
    const-string v0, "AndroidRuntime"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "FATAL EXCEPTION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "Fatal signal"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "Abort message"

    .line 431
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "SIGSEGV"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "SIGABRT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "backtrace:"

    .line 432
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "DEBUG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "OobeCrashShield"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "OobeKit"

    .line 433
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "OobeFlow"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "tombstoned"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "am_crash"

    .line 434
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "am_proc_died"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "F libc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "Force finishing activity"

    .line 435
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_93

    const-string v0, "Process "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_91

    const-string v0, "has died"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_91

    goto :goto_93

    :cond_91
    const/4 p0, 0x0

    goto :goto_94

    :cond_93
    :goto_93
    const/4 p0, 0x1

    :goto_94
    return p0
.end method

.method public static onEnter(Landroid/content/Context;)V
    .registers 5

    if-eqz p0, :cond_c

    .line 55
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_9

    move-object p0, v0

    .line 56
    :cond_9
    sput-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    goto :goto_16

    .line 57
    :cond_c
    sget-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    if-nez p0, :cond_16

    .line 58
    invoke-static {}, Laurabuyfix/OobeCrashShield;->resolveAppContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    :cond_16
    :goto_16
    const/4 p0, 0x1

    .line 60
    sput-boolean p0, Laurabuyfix/OobeCrashShield;->sActive:Z

    .line 61
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x1d4c0

    add-long/2addr v0, v2

    sput-wide v0, Laurabuyfix/OobeCrashShield;->sExpireAt:J

    .line 62
    invoke-static {}, Laurabuyfix/OobeCrashShield;->installIfNeeded()V

    .line 63
    invoke-static {}, Laurabuyfix/OobeCrashShield;->startLogcatOnce()V
    :try_end_29
    .catchall {:try_start_2 .. :try_end_29} :catchall_29

    :catchall_29
    return-void
.end method

.method public static onExit()V
    .registers 1

    const/4 v0, 0x0

    .line 68
    sput-boolean v0, Laurabuyfix/OobeCrashShield;->sActive:Z

    return-void
.end method

.method private static readAll(Ljava/io/File;)Ljava/lang/String;
    .registers 7

    .line 455
    const-string v0, ""

    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_3b

    .line 457
    :cond_b
    :try_start_b
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_3b

    .line 459
    :try_start_10
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x10000

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p0, v2

    new-array p0, p0, [B

    .line 460
    invoke-virtual {v1, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_31

    .line 461
    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, p0, v5, v2, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_30
    .catchall {:try_start_10 .. :try_end_30} :catchall_36

    goto :goto_32

    :cond_31
    move-object v3, v0

    .line 462
    :goto_32
    :try_start_32
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    return-object v3

    :catchall_36
    move-exception p0

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    throw p0
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_3b

    :catchall_3b
    :cond_3b
    :goto_3b
    return-object v0
.end method

.method private static readTail(Ljava/io/File;I)Ljava/lang/String;
    .registers 9

    if-eqz p0, :cond_6e

    .line 439
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_6e

    .line 441
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 442
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_59

    mul-int/lit8 p0, p1, 0x2

    int-to-long v3, p0

    cmp-long p0, v0, v3

    if-lez p0, :cond_1e

    sub-long v3, v0, v3

    .line 444
    :try_start_1b
    invoke-virtual {v2, v3, v4}, Ljava/io/FileInputStream;->skip(J)J

    :cond_1e
    int-to-long v3, p1

    const-wide/16 v5, 0x2

    mul-long/2addr v3, v5

    .line 445
    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p0, v0

    new-array p0, p0, [B

    .line 446
    invoke-virtual {v2, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v0

    if-gtz v0, :cond_35

    .line 447
    const-string p0, ""
    :try_end_31
    .catchall {:try_start_1b .. :try_end_31} :catchall_54

    .line 450
    :try_start_31
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_59

    return-object p0

    .line 448
    :cond_35
    :try_start_35
    new-instance v1, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v1, p0, v4, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 449
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    if-le p0, p1, :cond_50

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, p1

    invoke-virtual {v1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1
    :try_end_50
    .catchall {:try_start_35 .. :try_end_50} :catchall_54

    .line 450
    :cond_50
    :try_start_50
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_54
    move-exception p0

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    throw p0
    :try_end_59
    .catchall {:try_start_50 .. :try_end_59} :catchall_59

    :catchall_59
    move-exception p0

    .line 451
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "(read err "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")\n"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 439
    :cond_6e
    :goto_6e
    const-string p0, "(not found)\n"

    return-object p0
.end method

.method public static recordOnly(Landroid/content/Context;Ljava/lang/Throwable;)V
    .registers 7

    .line 245
    const-string v0, "aura_oobe_recovered.txt"

    const-string v1, "\n"

    .line 0
    const-string v2, "recordOnly recovered: "

    if-eqz p0, :cond_12

    .line 246
    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_f

    goto :goto_10

    :cond_f
    move-object v3, p0

    .line 247
    :goto_10
    sput-object v3, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    .line 249
    :cond_12
    const-string v3, "OobeCrashShield"

    const-string v4, "Recovered exception in OobeFlowView"

    invoke-static {v3, v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "recovered_in_OobeFlowView"

    invoke-static {v4}, Laurabuyfix/OobeCrashShield;->headerLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Laurabuyfix/OobeCrashShield;->stackString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 251
    invoke-static {p0, v0}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const/high16 v4, 0x40000

    if-eqz v3, :cond_43

    .line 252
    invoke-static {v3, v1, v4}, Laurabuyfix/OobeCrashShield;->writeAppendCapped(Ljava/io/File;Ljava/lang/String;I)V

    .line 253
    :cond_43
    invoke-static {p0, v0}, Laurabuyfix/OobeCrashShield;->dirFileInternal(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4c

    .line 254
    invoke-static {v0, v1, v4}, Laurabuyfix/OobeCrashShield;->writeAppendCapped(Ljava/io/File;Ljava/lang/String;I)V

    .line 255
    :cond_4c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_5c
    .catchall {:try_start_8 .. :try_end_5c} :catchall_5c

    :catchall_5c
    return-void
.end method

.method private static resolveAppContext()Landroid/content/Context;
    .registers 3

    const/4 v0, 0x0

    .line 503
    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 504
    const-string v2, "currentApplication"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 505
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 506
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Application;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_1a

    if-eqz v1, :cond_1a

    return-object v1

    :catchall_1a
    :cond_1a
    return-object v0
.end method

.method private static stackString(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3

    .line 472
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 473
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 474
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static startLogcatOnce()V
    .registers 6

    .line 271
    :try_start_0
    sget-boolean v0, Laurabuyfix/OobeCrashShield;->sLogStarted:Z

    if-eqz v0, :cond_5

    return-void

    .line 272
    :cond_5
    sget-object v0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    if-eqz v0, :cond_c

    sget-object v0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    goto :goto_10

    :cond_c
    invoke-static {}, Laurabuyfix/OobeCrashShield;->resolveAppContext()Landroid/content/Context;

    move-result-object v0

    :goto_10
    if-nez v0, :cond_13

    return-void

    .line 274
    :cond_13
    sput-object v0, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    const/4 v1, 0x1

    .line 275
    sput-boolean v1, Laurabuyfix/OobeCrashShield;->sLogStarted:Z

    .line 278
    const-string v2, "oobe_logcat.txt"

    invoke-static {v0, v2}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 279
    const-string v3, "oobe_logcat_prev.txt"

    invoke-static {v0, v3}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v2, :cond_3a

    .line 280
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_5f

    if-eqz v4, :cond_3a

    if-eqz v3, :cond_37

    .line 282
    :try_start_2e
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_37

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 283
    :cond_37
    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_3a
    .catchall {:try_start_2e .. :try_end_3a} :catchall_3a

    .line 286
    :catchall_3a
    :cond_3a
    :try_start_3a
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Laurabuyfix/OobeCrashShield$2;

    invoke-direct {v5, v3, v0}, Laurabuyfix/OobeCrashShield$2;-><init>(Ljava/io/File;Landroid/content/Context;)V

    const-string v3, "oobe-crashbuf-dump"

    invoke-direct {v4, v5, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 315
    invoke-virtual {v4, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 316
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 319
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Laurabuyfix/OobeCrashShield$3;

    invoke-direct {v4, v2, v0}, Laurabuyfix/OobeCrashShield$3;-><init>(Ljava/io/File;Landroid/content/Context;)V

    const-string v0, "oobe-logcat-stream"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 348
    invoke-virtual {v3, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 349
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    :try_end_5e
    .catchall {:try_start_3a .. :try_end_5e} :catchall_5f

    goto :goto_76

    :catchall_5f
    move-exception v0

    .line 351
    invoke-static {}, Laurabuyfix/OobeCrashShield;->ctxSafe()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startLogcat failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    :goto_76
    return-void
.end method

.method private static topActivity()Landroid/app/Activity;
    .registers 3

    const/4 v0, 0x0

    .line 493
    :try_start_1
    const-string v1, "aurabuyfix.MotionFx"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 494
    const-string v2, "topActivity"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 495
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 496
    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_18

    check-cast v1, Landroid/app/Activity;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_18

    return-object v1

    :catchall_18
    :cond_18
    return-object v0
.end method

.method public static trace(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 5

    .line 98
    const-string v0, "oobe_trace.txt"

    if-eqz p0, :cond_15

    .line 99
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_b

    goto :goto_c

    :cond_b
    move-object v1, p0

    .line 101
    :goto_c
    sput-object v1, Laurabuyfix/OobeCrashShield;->sAppCtx:Landroid/content/Context;

    .line 102
    invoke-static {v1, v0}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1, p1, p2}, Laurabuyfix/OobeCrashShield;->writeTraceLine(Ljava/io/File;Ljava/lang/String;Z)V

    .line 104
    :cond_15
    invoke-static {p0, v0}, Laurabuyfix/OobeCrashShield;->dirFileInternal(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-static {p0, p1, p2}, Laurabuyfix/OobeCrashShield;->writeTraceLine(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1c

    :catchall_1c
    return-void
.end method

.method private static writeAppendCapped(Ljava/io/File;Ljava/lang/String;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 484
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    int-to-long v2, p2

    cmp-long p2, v0, v2

    if-lez p2, :cond_13

    invoke-static {p0, p1}, Laurabuyfix/OobeCrashShield;->writeOverwrite(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_22

    .line 486
    :cond_13
    new-instance p2, Ljava/io/FileWriter;

    const/4 v0, 0x1

    invoke-direct {p2, p0, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    .line 487
    :try_start_19
    invoke-virtual {p2, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/FileWriter;->flush()V
    :try_end_1f
    .catchall {:try_start_19 .. :try_end_1f} :catchall_23

    invoke-virtual {p2}, Ljava/io/FileWriter;->close()V

    :goto_22
    return-void

    :catchall_23
    move-exception p0

    invoke-virtual {p2}, Ljava/io/FileWriter;->close()V

    throw p0
.end method

.method private static writeCrashLog(Ljava/lang/Throwable;Ljava/lang/String;)V
    .registers 5

    .line 261
    const-string v0, "aura_crash_last.txt"

    const-string v1, "\n"

    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Laurabuyfix/OobeCrashShield;->headerLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Laurabuyfix/OobeCrashShield;->stackString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    .line 262
    invoke-static {p1, v0}, Laurabuyfix/OobeCrashShield;->dirFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2b

    .line 263
    invoke-static {v1, p0}, Laurabuyfix/OobeCrashShield;->writeOverwrite(Ljava/io/File;Ljava/lang/String;)V

    .line 264
    :cond_2b
    invoke-static {p1, v0}, Laurabuyfix/OobeCrashShield;->dirFileInternal(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_34

    .line 265
    invoke-static {p1, p0}, Laurabuyfix/OobeCrashShield;->writeOverwrite(Ljava/io/File;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_4 .. :try_end_34} :catchall_34

    :catchall_34
    :cond_34
    return-void
.end method

.method private static writeOverwrite(Ljava/io/File;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 478
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 479
    :try_start_6
    const-string p0, "UTF-8"

    invoke-static {p0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_21

    .line 480
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_21
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    throw p0
.end method

.method private static writeTraceLine(Ljava/io/File;Ljava/lang/String;Z)V
    .registers 8

    .line 109
    const-string v0, "\n"

    if-nez p0, :cond_5

    return-void

    .line 111
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x80000

    cmp-long v1, v1, v3

    if-lez v1, :cond_19

    .line 112
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 114
    :cond_19
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "MM-dd HH:mm:ss.SSS"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 115
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 116
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ["

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_6e

    .line 118
    new-instance p1, Ljava/io/StringWriter;

    invoke-direct {p1}, Ljava/io/StringWriter;-><init>()V

    .line 119
    new-instance p2, Ljava/lang/Throwable;

    const-string v1, "stack_snapshot"

    invoke-direct {p2, v1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, p1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 120
    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    :cond_6e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 123
    new-instance p2, Ljava/io/FileOutputStream;

    const/4 v0, 0x1

    invoke-direct {p2, p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_82
    .catchall {:try_start_5 .. :try_end_82} :catchall_98

    .line 125
    :try_start_82
    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 126
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_88
    .catchall {:try_start_82 .. :try_end_88} :catchall_93

    .line 127
    :try_start_88
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_8f
    .catchall {:try_start_88 .. :try_end_8f} :catchall_8f

    .line 129
    :catchall_8f
    :try_start_8f
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    goto :goto_98

    :catchall_93
    move-exception p0

    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 130
    throw p0
    :try_end_98
    .catchall {:try_start_8f .. :try_end_98} :catchall_98

    :catchall_98
    :goto_98
    return-void
.end method
