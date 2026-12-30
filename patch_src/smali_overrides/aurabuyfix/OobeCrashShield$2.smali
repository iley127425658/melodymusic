.class Laurabuyfix/OobeCrashShield$2;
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

.field final synthetic val$prev:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 286
    iput-object p1, p0, Laurabuyfix/OobeCrashShield$2;->val$prev:Ljava/io/File;

    iput-object p2, p0, Laurabuyfix/OobeCrashShield$2;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 288
    const-string v0, "UTF-8"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 290
    :try_start_4
    new-instance v3, Ljava/lang/ProcessBuilder;

    const-string v4, "logcat"

    const-string v5, "-d"

    const-string v6, "-b"

    const-string v7, "crash"

    const-string v8, "-v"

    const-string v9, "threadtime"

    const-string v10, "-t"

    const-string v11, "200"

    filled-new-array/range {v4 .. v11}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v4, 0x1

    .line 291
    invoke-virtual {v3, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 292
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 293
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move v7, v1

    .line 296
    :goto_3e
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_53

    const/16 v9, 0x190

    if-ge v7, v9, :cond_53

    .line 297
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_3e

    .line 300
    :cond_53
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 301
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_8c

    iget-object v3, p0, Laurabuyfix/OobeCrashShield$2;->val$prev:Ljava/io/File;

    if-eqz v3, :cond_8c

    .line 302
    new-instance v3, Ljava/io/BufferedWriter;

    new-instance v5, Ljava/io/OutputStreamWriter;

    new-instance v7, Ljava/io/FileOutputStream;

    iget-object v8, p0, Laurabuyfix/OobeCrashShield$2;->val$prev:Ljava/io/File;

    invoke-direct {v7, v8, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {v5, v7, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, v5}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_75
    .catchall {:try_start_4 .. :try_end_75} :catchall_92

    .line 303
    :try_start_75
    const-string v0, "=== crash buffer dump on new session ===\n"

    invoke-virtual {v3, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 304
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 305
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->flush()V

    .line 306
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V
    :try_end_87
    .catchall {:try_start_75 .. :try_end_87} :catchall_89

    move-object v2, v3

    goto :goto_8c

    :catchall_89
    move-exception v0

    move-object v2, v3

    goto :goto_93

    :cond_8c
    :goto_8c
    if-eqz v2, :cond_ac

    .line 311
    :goto_8e
    :try_start_8e
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_ac

    goto :goto_ac

    :catchall_92
    move-exception v0

    .line 309
    :goto_93
    :try_start_93
    iget-object v3, p0, Laurabuyfix/OobeCrashShield$2;->val$app:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "crash buffer dump failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v1}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_a9
    .catchall {:try_start_93 .. :try_end_a9} :catchall_ad

    if-eqz v2, :cond_ac

    goto :goto_8e

    :catchall_ac
    :cond_ac
    :goto_ac
    return-void

    :catchall_ad
    move-exception v0

    if-eqz v2, :cond_b3

    .line 311
    :try_start_b0
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_b3
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_b3

    .line 312
    :catchall_b3
    :cond_b3
    throw v0
.end method
