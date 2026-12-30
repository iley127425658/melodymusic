.class public final Laurabuyfix/MixLog;
.super Ljava/lang/Object;
.source "MixLog.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_BYTES:J = 0x300000L

.field private static activePath:Ljava/lang/String;

.field private static writer:Ljava/io/BufferedWriter;

.field private static writtenBytes:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/MixLog;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static append(Ljava/io/File;Ljava/lang/String;)V
    .locals 7

    .line 24
    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 27
    :cond_0
    sget-object v0, Laurabuyfix/MixLog;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 29
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "auramix_diag.log"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 30
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 31
    sget-object v3, Laurabuyfix/MixLog;->writer:Ljava/io/BufferedWriter;

    if-eqz v3, :cond_1

    sget-object v3, Laurabuyfix/MixLog;->activePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 32
    :cond_1
    invoke-static {}, Laurabuyfix/MixLog;->closeQuietly()V

    .line 33
    invoke-static {v1, v2}, Laurabuyfix/MixLog;->openWriter(Ljava/io/File;Ljava/lang/String;)V

    .line 35
    :cond_2
    sget-wide v3, Laurabuyfix/MixLog;->writtenBytes:J

    const-wide/32 v5, 0x300000

    cmp-long v3, v3, v5

    if-lez v3, :cond_5

    .line 36
    invoke-static {}, Laurabuyfix/MixLog;->closeQuietly()V

    .line 37
    new-instance v3, Ljava/io/File;

    const-string v4, "auramix_diag.prev.log"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 39
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 41
    :cond_3
    invoke-virtual {v1, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p0, :cond_4

    .line 43
    :try_start_1
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v3, 0x0

    invoke-direct {p0, v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    goto :goto_0

    .line 44
    :catchall_0
    move-exception p0

    .line 47
    :cond_4
    :goto_0
    :try_start_2
    invoke-static {v1, v2}, Laurabuyfix/MixLog;->openWriter(Ljava/io/File;Ljava/lang/String;)V

    .line 49
    :cond_5
    sget-object p0, Laurabuyfix/MixLog;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 50
    sget-object p0, Laurabuyfix/MixLog;->writer:Ljava/io/BufferedWriter;

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/io/BufferedWriter;->write(I)V

    .line 51
    sget-object p0, Laurabuyfix/MixLog;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p0}, Ljava/io/BufferedWriter;->flush()V

    .line 52
    sget-wide v1, Laurabuyfix/MixLog;->writtenBytes:J

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length p0, p0

    int-to-long p0, p0

    const-wide/16 v3, 0x1

    add-long/2addr p0, v3

    add-long/2addr v1, p0

    sput-wide v1, Laurabuyfix/MixLog;->writtenBytes:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 55
    goto :goto_1

    .line 53
    :catchall_1
    move-exception p0

    .line 54
    :try_start_3
    invoke-static {}, Laurabuyfix/MixLog;->closeQuietly()V

    .line 56
    :goto_1
    monitor-exit v0

    .line 57
    return-void

    .line 56
    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0

    .line 25
    :cond_6
    :goto_2
    return-void
.end method

.method private static closeQuietly()V
    .locals 2

    .line 71
    sget-object v0, Laurabuyfix/MixLog;->writer:Ljava/io/BufferedWriter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 73
    :try_start_0
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    goto :goto_0

    .line 74
    :catchall_0
    move-exception v0

    .line 77
    :goto_0
    :try_start_1
    sget-object v0, Laurabuyfix/MixLog;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 79
    goto :goto_1

    .line 78
    :catchall_1
    move-exception v0

    .line 80
    :goto_1
    sput-object v1, Laurabuyfix/MixLog;->writer:Ljava/io/BufferedWriter;

    .line 82
    :cond_0
    sput-object v1, Laurabuyfix/MixLog;->activePath:Ljava/lang/String;

    .line 83
    return-void
.end method

.method private static openWriter(Ljava/io/File;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 61
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 62
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 64
    :cond_0
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    const/16 v2, 0x2000

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    sput-object v0, Laurabuyfix/MixLog;->writer:Ljava/io/BufferedWriter;

    .line 66
    sput-object p1, Laurabuyfix/MixLog;->activePath:Ljava/lang/String;

    .line 67
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide p0

    sput-wide p0, Laurabuyfix/MixLog;->writtenBytes:J

    .line 68
    return-void
.end method
