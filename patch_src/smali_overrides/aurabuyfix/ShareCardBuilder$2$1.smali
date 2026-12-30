.class Laurabuyfix/ShareCardBuilder$2$1;
.super Ljava/lang/Object;
.source "ShareCardBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ShareCardBuilder$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ShareCardBuilder$2;

.field final synthetic val$fbmp:Landroid/graphics/Bitmap;

.field final synthetic val$ferr:Ljava/lang/String;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Laurabuyfix/ShareCardBuilder$2;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/net/Uri;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 149
    iput-object p1, p0, Laurabuyfix/ShareCardBuilder$2$1;->this$0:Laurabuyfix/ShareCardBuilder$2;

    iput-object p2, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$fbmp:Landroid/graphics/Bitmap;

    iput-object p3, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$ferr:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$uri:Landroid/net/Uri;

    iput-object p5, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 151
    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$fbmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$2$1;->this$0:Laurabuyfix/ShareCardBuilder$2;

    iget-object v0, v0, Laurabuyfix/ShareCardBuilder$2;->val$act:Landroid/app/Activity;

    if-nez v0, :cond_b

    goto :goto_1d

    .line 155
    :cond_b
    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$2$1;->this$0:Laurabuyfix/ShareCardBuilder$2;

    iget-object v0, v0, Laurabuyfix/ShareCardBuilder$2;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$fbmp:Landroid/graphics/Bitmap;

    iget-object v2, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$uri:Landroid/net/Uri;

    iget-object v3, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$file:Ljava/io/File;

    iget-object v4, p0, Laurabuyfix/ShareCardBuilder$2$1;->this$0:Laurabuyfix/ShareCardBuilder$2;

    iget-object v4, v4, Laurabuyfix/ShareCardBuilder$2;->val$ctrl:Ljava/lang/Object;

    # invokes: Laurabuyfix/ShareCardBuilder;->showInPosterDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;Ljava/lang/Object;)V
    invoke-static {v0, v1, v2, v3, v4}, Laurabuyfix/ShareCardBuilder;->access$300(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;Ljava/lang/Object;)V

    return-void

    .line 152
    :cond_1d
    :goto_1d
    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$2$1;->this$0:Laurabuyfix/ShareCardBuilder$2;

    iget-object v0, v0, Laurabuyfix/ShareCardBuilder$2;->val$ctx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u751f\u6210\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laurabuyfix/ShareCardBuilder$2$1;->val$ferr:Ljava/lang/String;

    if-eqz v2, :cond_2d

    goto :goto_2f

    :cond_2d
    const-string v2, "\u672a\u77e5\u9519\u8bef"

    :goto_2f
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
