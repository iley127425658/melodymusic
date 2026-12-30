.class Laurabuyfix/AuraPoster$9;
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

.field final synthetic val$modIdx:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1572
    iput-object p1, p0, Laurabuyfix/AuraPoster$9;->val$act:Landroid/app/Activity;

    iput p2, p0, Laurabuyfix/AuraPoster$9;->val$modIdx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1574
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_d

    iget-object v0, p0, Laurabuyfix/AuraPoster$9;->val$act:Landroid/app/Activity;

    iget v1, p0, Laurabuyfix/AuraPoster$9;->val$modIdx:I

    check-cast p1, Landroid/widget/TextView;

    # invokes: Laurabuyfix/AuraPoster;->regeneratePosterWithModules(Landroid/app/Activity;ILandroid/widget/TextView;)V
    invoke-static {v0, v1, p1}, Laurabuyfix/AuraPoster;->access$1500(Landroid/app/Activity;ILandroid/widget/TextView;)V

    :cond_d
    return-void
.end method
