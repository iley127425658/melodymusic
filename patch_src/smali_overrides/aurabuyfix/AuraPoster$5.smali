.class Laurabuyfix/AuraPoster$5;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1515
    iput-object p1, p0, Laurabuyfix/AuraPoster$5;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 1516
    iget-object p1, p0, Laurabuyfix/AuraPoster$5;->val$act:Landroid/app/Activity;

    # invokes: Laurabuyfix/AuraPoster;->cycleTemplateAndRegenerate(Landroid/app/Activity;)V
    invoke-static {p1}, Laurabuyfix/AuraPoster;->access$1300(Landroid/app/Activity;)V

    return-void
.end method
