.class Laurabuyfix/ProgressEnhance$3;
.super Ljava/lang/Object;
.source "ProgressEnhance.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ProgressEnhance;->requestPersistAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 471
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    const-string v0, "persist async: "

    const-wide/16 v1, 0x15e

    .line 475
    :try_start_4
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_7} :catch_7

    :catch_7
    const/4 v1, 0x0

    .line 479
    :try_start_8
    # getter for: Laurabuyfix/ProgressEnhance;->sTrackKey:Ljava/lang/String;
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$000()Ljava/lang/String;

    move-result-object v2

    .line 480
    # getter for: Laurabuyfix/ProgressEnhance;->sDurMs:J
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$100()J

    move-result-wide v3

    if-eqz v2, :cond_7f

    .line 481
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_7f

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-gtz v5, :cond_1f

    goto :goto_7f

    .line 482
    :cond_1f
    # getter for: Laurabuyfix/ProgressEnhance;->sWave:[B
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$200()[B

    move-result-object v5

    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 483
    # invokes: Laurabuyfix/ProgressEnhance;->analyzeChapters(J)[F
    invoke-static {v3, v4}, Laurabuyfix/ProgressEnhance;->access$300(J)[F

    move-result-object v6

    .line 484
    # invokes: Laurabuyfix/ProgressEnhance;->analyzeClimax(J)[F
    invoke-static {v3, v4}, Laurabuyfix/ProgressEnhance;->access$400(J)[F

    move-result-object v7

    .line 487
    array-length v8, v6

    if-nez v8, :cond_3f

    # getter for: Laurabuyfix/ProgressEnhance;->sChapterFracs:[F
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$500()[F

    move-result-object v8

    array-length v8, v8

    if-lez v8, :cond_3f

    # getter for: Laurabuyfix/ProgressEnhance;->sChapterFracs:[F
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$500()[F

    move-result-object v6

    .line 488
    :cond_3f
    array-length v8, v7

    if-nez v8, :cond_4d

    # getter for: Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$600()[F

    move-result-object v8

    array-length v8, v8

    if-lez v8, :cond_4d

    # getter for: Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$600()[F

    move-result-object v7

    .line 489
    :cond_4d
    # getter for: Laurabuyfix/ProgressEnhance;->sTrackKey:Ljava/lang/String;
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$000()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_63

    .line 490
    array-length v8, v6

    if-lez v8, :cond_5d

    # setter for: Laurabuyfix/ProgressEnhance;->sChapterFracs:[F
    invoke-static {v6}, Laurabuyfix/ProgressEnhance;->access$502([F)[F

    .line 491
    :cond_5d
    array-length v8, v7

    if-lez v8, :cond_63

    # setter for: Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F
    invoke-static {v7}, Laurabuyfix/ProgressEnhance;->access$602([F)[F

    .line 493
    :cond_63
    invoke-static {}, Laurabuyfix/ProgressEnhance;->waveEnabled()Z

    move-result v8

    if-nez v8, :cond_6f

    invoke-static {}, Laurabuyfix/ProgressEnhance;->chapterEnabled()Z

    move-result v8

    if-eqz v8, :cond_72

    .line 494
    :cond_6f
    # invokes: Laurabuyfix/ProgressEnhance;->saveBin(Ljava/lang/String;J[B[F[F)V
    invoke-static/range {v2 .. v7}, Laurabuyfix/ProgressEnhance;->access$700(Ljava/lang/String;J[B[F[F)V
    :try_end_72
    .catchall {:try_start_8 .. :try_end_72} :catchall_8c

    .line 499
    :cond_72
    # getter for: Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$800()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 500
    :try_start_77
    # setter for: Laurabuyfix/ProgressEnhance;->sPersistQueued:Z
    invoke-static {v1}, Laurabuyfix/ProgressEnhance;->access$902(Z)Z

    .line 501
    monitor-exit v2

    goto :goto_a7

    :catchall_7c
    move-exception v0

    monitor-exit v2
    :try_end_7e
    .catchall {:try_start_77 .. :try_end_7e} :catchall_7c

    throw v0

    .line 499
    :cond_7f
    :goto_7f
    # getter for: Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$800()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 500
    :try_start_84
    # setter for: Laurabuyfix/ProgressEnhance;->sPersistQueued:Z
    invoke-static {v1}, Laurabuyfix/ProgressEnhance;->access$902(Z)Z

    .line 501
    monitor-exit v2

    return-void

    :catchall_89
    move-exception v0

    monitor-exit v2
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_89

    throw v0

    :catchall_8c
    move-exception v2

    .line 497
    :try_start_8d
    const-string v3, "ProgressEnh"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9e
    .catchall {:try_start_8d .. :try_end_9e} :catchall_ab

    .line 499
    # getter for: Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$800()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 500
    :try_start_a3
    # setter for: Laurabuyfix/ProgressEnhance;->sPersistQueued:Z
    invoke-static {v1}, Laurabuyfix/ProgressEnhance;->access$902(Z)Z

    .line 501
    monitor-exit v0

    :goto_a7
    return-void

    :catchall_a8
    move-exception v1

    monitor-exit v0
    :try_end_aa
    .catchall {:try_start_a3 .. :try_end_aa} :catchall_a8

    throw v1

    :catchall_ab
    move-exception v0

    .line 499
    # getter for: Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$800()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 500
    :try_start_b1
    # setter for: Laurabuyfix/ProgressEnhance;->sPersistQueued:Z
    invoke-static {v1}, Laurabuyfix/ProgressEnhance;->access$902(Z)Z

    .line 501
    monitor-exit v2
    :try_end_b5
    .catchall {:try_start_b1 .. :try_end_b5} :catchall_b6

    .line 502
    throw v0

    :catchall_b6
    move-exception v0

    .line 501
    :try_start_b7
    monitor-exit v2
    :try_end_b8
    .catchall {:try_start_b7 .. :try_end_b8} :catchall_b6

    throw v0
.end method
