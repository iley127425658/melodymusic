.class Laurabuyfix/LyricDiskCache$5;
.super Ljava/lang/Object;
.source "LyricDiskCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LyricDiskCache;->clearAllAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 257
    :try_start_0
    # invokes: Laurabuyfix/LyricDiskCache;->dir()Ljava/io/File;
    invoke-static {}, Laurabuyfix/LyricDiskCache;->access$400()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 258
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_25

    .line 259
    :cond_d
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 260
    array-length v1, v0

    const/4 v2, 0x0

    :goto_15
    if-ge v2, v1, :cond_25

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_22

    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_25

    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :catchall_25
    :cond_25
    :goto_25
    return-void
.end method
