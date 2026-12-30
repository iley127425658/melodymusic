.class Laurabuyfix/LyricDiskCache$2;
.super Ljava/lang/Object;
.source "LyricDiskCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LyricDiskCache;->putAsync(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$rawKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 152
    iput-object p1, p0, Laurabuyfix/LyricDiskCache$2;->val$rawKey:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/LyricDiskCache$2;->val$body:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 155
    :try_start_0
    iget-object v0, p0, Laurabuyfix/LyricDiskCache$2;->val$rawKey:Ljava/lang/String;

    # invokes: Laurabuyfix/LyricDiskCache;->fileFor(Ljava/lang/String;)Ljava/io/File;
    invoke-static {v0}, Laurabuyfix/LyricDiskCache;->access$000(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 157
    :cond_9
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_18

    .line 158
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_18

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 159
    :cond_18
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 160
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".tmp"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 161
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_96

    .line 163
    :try_start_3b
    new-instance v5, Ljava/io/OutputStreamWriter;

    # getter for: Laurabuyfix/LyricDiskCache;->UTF8:Ljava/nio/charset/Charset;
    invoke-static {}, Laurabuyfix/LyricDiskCache;->access$100()Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v5, v4, v6}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 164
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Laurabuyfix/LyricDiskCache$2;->val$rawKey:Ljava/lang/String;

    invoke-static {v7}, Laurabuyfix/LyricDiskCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\t"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 165
    iget-object v6, p0, Laurabuyfix/LyricDiskCache$2;->val$body:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 166
    invoke-virtual {v5}, Ljava/io/OutputStreamWriter;->flush()V

    .line 167
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/FileDescriptor;->sync()V
    :try_end_75
    .catchall {:try_start_3b .. :try_end_75} :catchall_91

    .line 169
    :try_start_75
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 171
    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4
    :try_end_7c
    .catchall {:try_start_75 .. :try_end_7c} :catchall_96

    if-nez v4, :cond_8a

    .line 173
    :try_start_7e
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_87

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 174
    :cond_87
    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_8a
    .catchall {:try_start_7e .. :try_end_8a} :catchall_8a

    .line 177
    :catchall_8a
    :cond_8a
    :try_start_8a
    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setLastModified(J)Z

    .line 178
    # invokes: Laurabuyfix/LyricDiskCache;->maybeEnforce(J)V
    invoke-static {v1, v2}, Laurabuyfix/LyricDiskCache;->access$200(J)V

    goto :goto_96

    :catchall_91
    move-exception v0

    .line 169
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 170
    throw v0
    :try_end_96
    .catchall {:try_start_8a .. :try_end_96} :catchall_96

    :catchall_96
    :goto_96
    return-void
.end method
