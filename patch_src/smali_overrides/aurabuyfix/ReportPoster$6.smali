.class final Laurabuyfix/ReportPoster$6;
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

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1191
    iput-object p1, p0, Laurabuyfix/ReportPoster$6;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Laurabuyfix/ReportPoster$6;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1192
    iget-object p1, p0, Laurabuyfix/ReportPoster$6;->val$act:Landroid/app/Activity;

    invoke-static {}, Laurabuyfix/ReportPoster;->access$200()Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/ReportPoster$6;->val$bmp:Landroid/graphics/Bitmap;

    invoke-static {p1, v0, v1}, Laurabuyfix/ReportPoster;->access$1200(Landroid/app/Activity;Landroid/net/Uri;Landroid/graphics/Bitmap;)V

    return-void
.end method
