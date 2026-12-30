.class Laurabuyfix/OobeCrashShield$3;
.super Ljava/lang/Object;
.source "OobeCrashShield.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeCrashShield;->startLogcatOnce()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$cur:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 319
    iput-object p1, p0, Laurabuyfix/OobeCrashShield$3;->val$cur:Ljava/io/File;

    iput-object p2, p0, Laurabuyfix/OobeCrashShield$3;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 321
    const-string v0, "UTF-8"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 323
    :try_start_4
    new-instance v3, Ljava/io/BufferedWriter;

    new-instance v4, Ljava/io/OutputStreamWriter;

    new-instance v5, Ljava/io/FileOutputStream;

    iget-object v6, p0, Laurabuyfix/OobeCrashShield$3;->val$cur:Ljava/io/File;

    invoke-direct {v5, v6, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    const/16 v5, 0x4000

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_8f

    .line 324
    :try_start_1b
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v4, "logcat"

    const-string v6, "-v"

    const-string v7, "threadtime"

    const-string v8, "-t"

    const-string v9, "500"

    filled-new-array {v4, v6, v7, v8, v9}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v4, 0x1

    .line 325
    invoke-virtual {v2, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 326
    # setter for: Laurabuyfix/OobeCrashShield;->sLogProc:Ljava/lang/Process;
    invoke-static {v2}, Laurabuyfix/OobeCrashShield;->access$602(Ljava/lang/Process;)Ljava/lang/Process;

    .line 327
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {v7, v8, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v6, v7, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 329
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move v0, v1

    .line 331
    :cond_51
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7f

    .line 332
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v7

    const-wide/32 v11, 0x2bf20

    cmp-long v9, v9, v11

    if-lez v9, :cond_64

    goto :goto_7f

    .line 333
    :cond_64
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 334
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->newLine()V

    add-int/2addr v0, v4

    .line 336
    rem-int/lit8 v5, v0, 0x5

    if-nez v5, :cond_72

    invoke-virtual {v3}, Ljava/io/BufferedWriter;->flush()V

    .line 337
    :cond_72
    iget-object v5, p0, Laurabuyfix/OobeCrashShield$3;->val$cur:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v9

    const-wide/32 v11, 0x800000

    cmp-long v5, v9, v11

    if-lez v5, :cond_51

    .line 339
    :cond_7f
    :goto_7f
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->flush()V

    .line 340
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_85
    .catchall {:try_start_1b .. :try_end_85} :catchall_8c

    .line 344
    :try_start_85
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->flush()V

    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V
    :try_end_8b
    .catchall {:try_start_85 .. :try_end_8b} :catchall_ae

    goto :goto_ae

    :catchall_8c
    move-exception v0

    move-object v2, v3

    goto :goto_90

    :catchall_8f
    move-exception v0

    .line 342
    :goto_90
    :try_start_90
    iget-object v3, p0, Laurabuyfix/OobeCrashShield$3;->val$app:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "logcat stream ended: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v1}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_a6
    .catchall {:try_start_90 .. :try_end_a6} :catchall_af

    if-eqz v2, :cond_ae

    .line 344
    :try_start_a8
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V

    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_ae
    .catchall {:try_start_a8 .. :try_end_ae} :catchall_ae

    :catchall_ae
    :cond_ae
    :goto_ae
    return-void

    :catchall_af
    move-exception v0

    if-eqz v2, :cond_b8

    :try_start_b2
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V

    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_b8
    .catchall {:try_start_b2 .. :try_end_b8} :catchall_b8

    .line 345
    :catchall_b8
    :cond_b8
    throw v0
.end method
