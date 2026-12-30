.class final Laurabuyfix/OobeCrashShield$HandlerImpl;
.super Ljava/lang/Object;
.source "OobeCrashShield.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/OobeCrashShield;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HandlerImpl"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/OobeCrashShield$1;)V
    .registers 2

    .line 147
    invoke-direct {p0}, Laurabuyfix/OobeCrashShield$HandlerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 7

    .line 151
    :try_start_0
    # getter for: Laurabuyfix/OobeCrashShield;->sActive:Z
    invoke-static {}, Laurabuyfix/OobeCrashShield;->access$100()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    # getter for: Laurabuyfix/OobeCrashShield;->sExpireAt:J
    invoke-static {}, Laurabuyfix/OobeCrashShield;->access$200()J

    move-result-wide v2
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_1b

    cmp-long v0, v0, v2

    if-gez v0, :cond_1b

    .line 158
    :try_start_12
    # invokes: Laurabuyfix/OobeCrashShield;->handleGuarded(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    invoke-static {p1, p2}, Laurabuyfix/OobeCrashShield;->access$400(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_1a

    :catchall_16
    move-exception p2

    .line 160
    # invokes: Laurabuyfix/OobeCrashShield;->delegate(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    invoke-static {p1, p2}, Laurabuyfix/OobeCrashShield;->access$300(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :goto_1a
    return-void

    .line 154
    :catchall_1b
    :cond_1b
    # invokes: Laurabuyfix/OobeCrashShield;->delegate(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    invoke-static {p1, p2}, Laurabuyfix/OobeCrashShield;->access$300(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method
