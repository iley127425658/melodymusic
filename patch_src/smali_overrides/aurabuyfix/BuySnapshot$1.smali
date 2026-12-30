.class final Laurabuyfix/BuySnapshot$1;
.super Ljava/lang/Object;
.source "BuySnapshot.java"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuySnapshot;->capture(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 59
    iput-object p1, p0, Laurabuyfix/BuySnapshot$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Laurabuyfix/BuySnapshot$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPixelCopyFinished(I)V
    .locals 2

    const/4 v0, 0x0

    .line 62
    invoke-static {v0}, Laurabuyfix/BuySnapshot;->access$002(Z)Z

    if-nez p1, :cond_1

    .line 65
    :try_start_0
    iget-object p1, p0, Laurabuyfix/BuySnapshot$1;->val$act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v1, 0x20

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    .line 66
    :cond_0
    iget-object p0, p0, Laurabuyfix/BuySnapshot$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-static {p0}, Laurabuyfix/BuySnapshot;->access$102(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 67
    invoke-static {v0}, Laurabuyfix/BuySnapshot;->access$202(Z)Z

    goto :goto_0

    .line 69
    :cond_1
    iget-object p0, p0, Laurabuyfix/BuySnapshot$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
