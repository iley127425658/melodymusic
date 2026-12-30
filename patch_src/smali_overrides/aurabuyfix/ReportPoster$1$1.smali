.class Laurabuyfix/ReportPoster$1$1;
.super Ljava/lang/Object;
.source "ReportPoster.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportPoster$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportPoster$1;

.field final synthetic val$ferr:Ljava/lang/String;

.field final synthetic val$ff:Ljava/io/File;

.field final synthetic val$fp:Landroid/graphics/Bitmap;

.field final synthetic val$fu:Landroid/net/Uri;


# direct methods
.method constructor <init>(Laurabuyfix/ReportPoster$1;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
    .locals 0

    .line 126
    iput-object p1, p0, Laurabuyfix/ReportPoster$1$1;->this$0:Laurabuyfix/ReportPoster$1;

    iput-object p2, p0, Laurabuyfix/ReportPoster$1$1;->val$ferr:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/ReportPoster$1$1;->val$fp:Landroid/graphics/Bitmap;

    iput-object p4, p0, Laurabuyfix/ReportPoster$1$1;->val$fu:Landroid/net/Uri;

    iput-object p5, p0, Laurabuyfix/ReportPoster$1$1;->val$ff:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 128
    invoke-static {}, Laurabuyfix/ReportPoster;->access$400()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 129
    iget-object v0, p0, Laurabuyfix/ReportPoster$1$1;->this$0:Laurabuyfix/ReportPoster$1;

    iget-object v0, v0, Laurabuyfix/ReportPoster$1;->val$btn:Landroid/view/View;

    const/4 v1, 0x1

    const-string v2, "\u5bfc\u51fa\u542c\u6b4c\u6d77\u62a5"

    invoke-static {v0, v1, v2}, Laurabuyfix/ReportPoster;->access$500(Landroid/view/View;ZLjava/lang/String;)V

    .line 130
    iget-object v0, p0, Laurabuyfix/ReportPoster$1$1;->this$0:Laurabuyfix/ReportPoster$1;

    iget-object v0, v0, Laurabuyfix/ReportPoster$1;->val$ctx:Landroid/content/Context;

    .line 131
    iget-object v1, p0, Laurabuyfix/ReportPoster$1$1;->val$ferr:Ljava/lang/String;

    if-nez v1, :cond_3

    iget-object v1, p0, Laurabuyfix/ReportPoster$1$1;->val$fp:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    goto :goto_1

    .line 135
    :cond_0
    iget-object v1, p0, Laurabuyfix/ReportPoster$1$1;->val$fu:Landroid/net/Uri;

    if-eqz v1, :cond_1

    .line 136
    const-string v1, "\u5df2\u4fdd\u5b58\u5230\u76f8\u518c\uff1aPictures/AliveSmusic"

    invoke-static {v0, v1}, Laurabuyfix/ReportPoster;->access$600(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 137
    :cond_1
    iget-object v1, p0, Laurabuyfix/ReportPoster$1$1;->val$ff:Ljava/io/File;

    if-eqz v1, :cond_2

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6d77\u62a5\u5df2\u4fdd\u5b58\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/ReportPoster$1$1;->val$ff:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/ReportPoster;->access$600(Landroid/content/Context;Ljava/lang/String;)V

    .line 140
    :cond_2
    :goto_0
    iget-object v0, p0, Laurabuyfix/ReportPoster$1$1;->this$0:Laurabuyfix/ReportPoster$1;

    iget-object v0, v0, Laurabuyfix/ReportPoster$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Laurabuyfix/ReportPoster$1$1;->val$fp:Landroid/graphics/Bitmap;

    iget-object v2, p0, Laurabuyfix/ReportPoster$1$1;->val$fu:Landroid/net/Uri;

    iget-object v3, p0, Laurabuyfix/ReportPoster$1$1;->val$ff:Ljava/io/File;

    invoke-static {v0, v1, v2, v3}, Laurabuyfix/ReportPoster;->access$700(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V

    .line 141
    return-void

    .line 132
    :cond_3
    :goto_1
    const-string v1, "\u6d77\u62a5\u751f\u6210\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    invoke-static {v0, v1}, Laurabuyfix/ReportPoster;->access$600(Landroid/content/Context;Ljava/lang/String;)V

    .line 133
    return-void
.end method
