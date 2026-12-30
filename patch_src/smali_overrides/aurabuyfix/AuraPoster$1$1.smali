.class Laurabuyfix/AuraPoster$1$1;
.super Ljava/lang/Object;
.source "AuraPoster.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPoster$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AuraPoster$1;

.field final synthetic val$ferr:Ljava/lang/String;

.field final synthetic val$ff:Ljava/io/File;

.field final synthetic val$fp:Landroid/graphics/Bitmap;

.field final synthetic val$fu:Landroid/net/Uri;


# direct methods
.method constructor <init>(Laurabuyfix/AuraPoster$1;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 226
    iput-object p1, p0, Laurabuyfix/AuraPoster$1$1;->this$0:Laurabuyfix/AuraPoster$1;

    iput-object p2, p0, Laurabuyfix/AuraPoster$1$1;->val$ferr:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/AuraPoster$1$1;->val$fp:Landroid/graphics/Bitmap;

    iput-object p4, p0, Laurabuyfix/AuraPoster$1$1;->val$fu:Landroid/net/Uri;

    iput-object p5, p0, Laurabuyfix/AuraPoster$1$1;->val$ff:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 228
    # getter for: Laurabuyfix/AuraPoster;->EXPORTING:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Laurabuyfix/AuraPoster;->access$400()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 229
    iget-object v0, p0, Laurabuyfix/AuraPoster$1$1;->this$0:Laurabuyfix/AuraPoster$1;

    iget-object v0, v0, Laurabuyfix/AuraPoster$1;->val$btn:Landroid/view/View;

    const/4 v1, 0x1

    const-string v2, "\u5bfc\u51fa\u542c\u6b4c\u6d77\u62a5"

    # invokes: Laurabuyfix/AuraPoster;->setBtnState(Landroid/view/View;ZLjava/lang/String;)V
    invoke-static {v0, v1, v2}, Laurabuyfix/AuraPoster;->access$500(Landroid/view/View;ZLjava/lang/String;)V

    .line 230
    iget-object v0, p0, Laurabuyfix/AuraPoster$1$1;->this$0:Laurabuyfix/AuraPoster$1;

    iget-object v0, v0, Laurabuyfix/AuraPoster$1;->val$ctx:Landroid/content/Context;

    .line 231
    iget-object v1, p0, Laurabuyfix/AuraPoster$1$1;->val$ferr:Ljava/lang/String;

    if-nez v1, :cond_52

    iget-object v1, p0, Laurabuyfix/AuraPoster$1$1;->val$fp:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1f

    goto :goto_52

    .line 239
    :cond_1f
    iget-object v1, p0, Laurabuyfix/AuraPoster$1$1;->val$fu:Landroid/net/Uri;

    if-eqz v1, :cond_29

    .line 240
    const-string v1, "\u5df2\u4fdd\u5b58\u5230\u76f8\u518c\uff1aPictures/AliveSmusic"

    # invokes: Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Laurabuyfix/AuraPoster;->access$700(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_44

    .line 241
    :cond_29
    iget-object v1, p0, Laurabuyfix/AuraPoster$1$1;->val$ff:Ljava/io/File;

    if-eqz v1, :cond_44

    .line 242
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6d77\u62a5\u5df2\u4fdd\u5b58\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laurabuyfix/AuraPoster$1$1;->val$ff:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Laurabuyfix/AuraPoster;->access$700(Landroid/content/Context;Ljava/lang/String;)V

    .line 244
    :cond_44
    :goto_44
    iget-object v0, p0, Laurabuyfix/AuraPoster$1$1;->this$0:Laurabuyfix/AuraPoster$1;

    iget-object v0, v0, Laurabuyfix/AuraPoster$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Laurabuyfix/AuraPoster$1$1;->val$fp:Landroid/graphics/Bitmap;

    iget-object v2, p0, Laurabuyfix/AuraPoster$1$1;->val$fu:Landroid/net/Uri;

    iget-object v3, p0, Laurabuyfix/AuraPoster$1$1;->val$ff:Ljava/io/File;

    # invokes: Laurabuyfix/AuraPoster;->showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
    invoke-static {v0, v1, v2, v3}, Laurabuyfix/AuraPoster;->access$800(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V

    return-void

    .line 232
    :cond_52
    :goto_52
    iget-object v1, p0, Laurabuyfix/AuraPoster$1$1;->this$0:Laurabuyfix/AuraPoster$1;

    iget-object v1, v1, Laurabuyfix/AuraPoster$1;->val$ctrl:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/AuraPoster$1$1;->this$0:Laurabuyfix/AuraPoster$1;

    iget-object v2, v2, Laurabuyfix/AuraPoster$1;->val$btn:Landroid/view/View;

    # invokes: Laurabuyfix/AuraPoster;->fallbackHostPoster(Ljava/lang/Object;Landroid/view/View;)Z
    invoke-static {v1, v2}, Laurabuyfix/AuraPoster;->access$600(Ljava/lang/Object;Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_66

    .line 233
    const-string v1, "\u5df2\u81ea\u52a8\u56de\u9000\u539f\u7248\u6d77\u62a5\u5f15\u64ce\u7ee7\u7eed\u751f\u6210"

    # invokes: Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Laurabuyfix/AuraPoster;->access$700(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_6b

    .line 235
    :cond_66
    const-string v1, "\u6d77\u62a5\u751f\u6210\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    # invokes: Laurabuyfix/AuraPoster;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Laurabuyfix/AuraPoster;->access$700(Landroid/content/Context;Ljava/lang/String;)V

    :goto_6b
    return-void
.end method
