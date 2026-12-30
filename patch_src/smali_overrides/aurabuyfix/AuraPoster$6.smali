.class Laurabuyfix/AuraPoster$6;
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

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1530
    iput-object p1, p0, Laurabuyfix/AuraPoster$6;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Laurabuyfix/AuraPoster$6;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1532
    # getter for: Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;
    invoke-static {}, Laurabuyfix/AuraPoster;->access$200()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Laurabuyfix/AuraPoster$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u5df2\u4fdd\u5b58\u5728\u76f8\u518c Pictures/AliveSmusic"

    # invokes: Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v0}, Laurabuyfix/AuraPoster;->access$700(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2e

    .line 1533
    :cond_e
    iget-object p1, p0, Laurabuyfix/AuraPoster$6;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Laurabuyfix/AuraPoster$6;->val$file:Ljava/io/File;

    if-eqz v0, :cond_29

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u4fdd\u5b58\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Laurabuyfix/AuraPoster$6;->val$file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    :cond_29
    const-string v0, "\u5df2\u751f\u6210"

    :goto_2b
    # invokes: Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v0}, Laurabuyfix/AuraPoster;->access$700(Landroid/content/Context;Ljava/lang/String;)V

    :goto_2e
    return-void
.end method
