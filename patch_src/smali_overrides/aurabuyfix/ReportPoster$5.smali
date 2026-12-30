.class final Laurabuyfix/ReportPoster$5;
.super Ljava/lang/Object;
.source "ReportPoster.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportPoster;->showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/io/File;)V
    .locals 0

    .line 1180
    iput-object p1, p0, Laurabuyfix/ReportPoster$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Laurabuyfix/ReportPoster$5;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1182
    invoke-static {}, Laurabuyfix/ReportPoster;->access$200()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Laurabuyfix/ReportPoster$5;->val$act:Landroid/app/Activity;

    const-string v0, "\u5df2\u4fdd\u5b58\u5728\u76f8\u518c Pictures/AliveSmusic"

    invoke-static {p1, v0}, Laurabuyfix/ReportPoster;->access$600(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 1183
    :cond_0
    iget-object p1, p0, Laurabuyfix/ReportPoster$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Laurabuyfix/ReportPoster$5;->val$file:Ljava/io/File;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u4fdd\u5b58\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/ReportPoster$5;->val$file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "\u5df2\u751f\u6210"

    :goto_0
    invoke-static {p1, v0}, Laurabuyfix/ReportPoster;->access$600(Landroid/content/Context;Ljava/lang/String;)V

    .line 1184
    :goto_1
    return-void
.end method
