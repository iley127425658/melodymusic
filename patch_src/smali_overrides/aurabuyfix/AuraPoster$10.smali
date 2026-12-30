.class Laurabuyfix/AuraPoster$10;
.super Ljava/lang/Object;
.source "AuraPoster.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPoster;->showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;

.field final synthetic val$kind:I


# direct methods
.method constructor <init>(ILandroid/app/Activity;Landroid/graphics/Bitmap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1590
    iput p1, p0, Laurabuyfix/AuraPoster$10;->val$kind:I

    iput-object p2, p0, Laurabuyfix/AuraPoster$10;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Laurabuyfix/AuraPoster$10;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1593
    :try_start_0
    iget p1, p0, Laurabuyfix/AuraPoster$10;->val$kind:I

    if-nez p1, :cond_16

    # getter for: Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;
    invoke-static {}, Laurabuyfix/AuraPoster;->access$200()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 1594
    iget-object p1, p0, Laurabuyfix/AuraPoster$10;->val$act:Landroid/app/Activity;

    # getter for: Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;
    invoke-static {}, Laurabuyfix/AuraPoster;->access$200()Landroid/net/Uri;

    move-result-object v0

    const-string v1, "com.tencent.mobileqq"

    # invokes: Laurabuyfix/AuraPoster;->shareToPkg(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
    invoke-static {p1, v0, v1}, Laurabuyfix/AuraPoster;->access$1600(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V

    goto :goto_2d

    .line 1596
    :cond_16
    iget-object p1, p0, Laurabuyfix/AuraPoster$10;->val$act:Landroid/app/Activity;

    # getter for: Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;
    invoke-static {}, Laurabuyfix/AuraPoster;->access$200()Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/AuraPoster$10;->val$bmp:Landroid/graphics/Bitmap;

    # invokes: Laurabuyfix/AuraPoster;->sharePoster(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    invoke-static {p1, v0, v1}, Laurabuyfix/AuraPoster;->access$1400(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    goto :goto_2d

    .line 1599
    :catchall_22
    :try_start_22
    iget-object p1, p0, Laurabuyfix/AuraPoster$10;->val$act:Landroid/app/Activity;

    # getter for: Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;
    invoke-static {}, Laurabuyfix/AuraPoster;->access$200()Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/AuraPoster$10;->val$bmp:Landroid/graphics/Bitmap;

    # invokes: Laurabuyfix/AuraPoster;->sharePoster(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    invoke-static {p1, v0, v1}, Laurabuyfix/AuraPoster;->access$1400(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    :try_end_2d
    .catchall {:try_start_22 .. :try_end_2d} :catchall_2d

    :catchall_2d
    :goto_2d
    return-void
.end method
