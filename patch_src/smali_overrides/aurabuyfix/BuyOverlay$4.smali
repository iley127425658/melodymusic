.class final Laurabuyfix/BuyOverlay$4;
.super Ljava/lang/Object;
.source "BuyOverlay.java"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyOverlay;->captureSnapshot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$pb:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 559
    iput-object p1, p0, Laurabuyfix/BuyOverlay$4;->val$pb:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPixelCopyFinished(I)V
    .locals 0

    if-nez p1, :cond_0

    .line 561
    iget-object p1, p0, Laurabuyfix/BuyOverlay$4;->val$pb:Landroid/graphics/Bitmap;

    invoke-static {p1}, Laurabuyfix/BuyOverlay;->access$900(Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 562
    iget-object p0, p0, Laurabuyfix/BuyOverlay$4;->val$pb:Landroid/graphics/Bitmap;

    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$1000(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 564
    :cond_0
    :try_start_0
    iget-object p0, p0, Laurabuyfix/BuyOverlay$4;->val$pb:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
