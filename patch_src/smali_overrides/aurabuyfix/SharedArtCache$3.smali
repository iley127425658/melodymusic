.class final Laurabuyfix/SharedArtCache$3;
.super Ljava/lang/Object;
.source "SharedArtCache.java"

# interfaces
.implements Laurabuyfix/CoverOverlay$BitmapCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SharedArtCache;->onCover(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 152
    iput-object p1, p0, Laurabuyfix/SharedArtCache$3;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBitmap(Landroid/graphics/Bitmap;)V
    .locals 5

    .line 154
    invoke-static {}, Laurabuyfix/SharedArtCache;->access$000()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SharedArtCache$3;->val$url:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-eqz p1, :cond_0

    .line 156
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 157
    iget-object p0, p0, Laurabuyfix/SharedArtCache$3;->val$url:Ljava/lang/String;

    invoke-static {p0, p1}, Laurabuyfix/SharedArtCache;->putNativeBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 159
    :cond_0
    invoke-static {}, Laurabuyfix/SharedArtCache;->access$100()Ljava/util/Map;

    move-result-object p1

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 160
    :try_start_1
    invoke-static {}, Laurabuyfix/SharedArtCache;->access$100()Ljava/util/Map;

    move-result-object v0

    iget-object p0, p0, Laurabuyfix/SharedArtCache$3;->val$url:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x7530

    add-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_0
    return-void
.end method
