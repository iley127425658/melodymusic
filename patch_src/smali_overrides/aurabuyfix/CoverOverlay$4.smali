.class Laurabuyfix/CoverOverlay$4;
.super Ljava/lang/Object;
.source "CoverOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CoverOverlay;->fetchBitmapAsync(Ljava/lang/String;ILaurabuyfix/CoverOverlay$BitmapCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ck:Ljava/lang/String;

.field final synthetic val$reqPx:I

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Laurabuyfix/CoverOverlay$4;->val$url:Ljava/lang/String;

    iput p2, p0, Laurabuyfix/CoverOverlay$4;->val$reqPx:I

    iput-object p3, p0, Laurabuyfix/CoverOverlay$4;->val$ck:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 92
    iget-object v0, p0, Laurabuyfix/CoverOverlay$4;->val$url:Ljava/lang/String;

    iget v1, p0, Laurabuyfix/CoverOverlay$4;->val$reqPx:I

    invoke-static {v0, v1}, Laurabuyfix/CoverOverlay;->access$000(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 94
    :try_start_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Laurabuyfix/CoverOverlay;->access$100()Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/CoverOverlay$4;->val$ck:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Laurabuyfix/CoverOverlay;->access$100()Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/CoverOverlay$4;->val$ck:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    :catchall_0
    :cond_0
    invoke-static {}, Laurabuyfix/CoverOverlay;->access$300()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Laurabuyfix/CoverOverlay$4$1;

    invoke-direct {v2, p0, v0}, Laurabuyfix/CoverOverlay$4$1;-><init>(Laurabuyfix/CoverOverlay$4;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
