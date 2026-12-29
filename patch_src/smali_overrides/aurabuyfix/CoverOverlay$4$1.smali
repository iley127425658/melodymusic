.class Laurabuyfix/CoverOverlay$4$1;
.super Ljava/lang/Object;
.source "CoverOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CoverOverlay$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/CoverOverlay$4;

.field final synthetic val$result:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Laurabuyfix/CoverOverlay$4;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 96
    iput-object p1, p0, Laurabuyfix/CoverOverlay$4$1;->this$0:Laurabuyfix/CoverOverlay$4;

    iput-object p2, p0, Laurabuyfix/CoverOverlay$4$1;->val$result:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 99
    invoke-static {}, Laurabuyfix/CoverOverlay;->access$200()Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    .line 100
    :try_start_0
    invoke-static {}, Laurabuyfix/CoverOverlay;->access$200()Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/CoverOverlay$4$1;->this$0:Laurabuyfix/CoverOverlay$4;

    iget-object v2, v2, Laurabuyfix/CoverOverlay$4;->val$ck:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_0

    .line 101
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v1, v2

    .line 102
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 103
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_0
    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/CoverOverlay$BitmapCallback;

    if-eqz v1, :cond_1

    .line 105
    :try_start_1
    iget-object v2, p0, Laurabuyfix/CoverOverlay$4$1;->val$result:Landroid/graphics/Bitmap;

    invoke-interface {v1, v2}, Laurabuyfix/CoverOverlay$BitmapCallback;->onBitmap(Landroid/graphics/Bitmap;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_2
    return-void

    :catchall_1
    move-exception v1

    .line 102
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method
