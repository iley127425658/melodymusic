.class Laurabuyfix/AuraPoster$7;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1541
    iput-object p1, p0, Laurabuyfix/AuraPoster$7;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Laurabuyfix/AuraPoster$7;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1542
    iget-object p1, p0, Laurabuyfix/AuraPoster$7;->val$act:Landroid/app/Activity;

    # getter for: Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;
    invoke-static {}, Laurabuyfix/AuraPoster;->access$200()Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/AuraPoster$7;->val$bmp:Landroid/graphics/Bitmap;

    # invokes: Laurabuyfix/AuraPoster;->sharePoster(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V
    invoke-static {p1, v0, v1}, Laurabuyfix/AuraPoster;->access$1400(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V

    return-void
.end method
