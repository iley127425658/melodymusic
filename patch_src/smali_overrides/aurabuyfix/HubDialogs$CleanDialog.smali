.class final Laurabuyfix/HubDialogs$CleanDialog;
.super Landroid/app/Dialog;
.source "HubDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/HubDialogs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CleanDialog"
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 472
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$CleanDialog;->requestWindowFeature(I)Z

    return-void
.end method


# virtual methods
.method public show()V
    .locals 4

    .line 474
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 476
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/HubDialogs$CleanDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 478
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x400

    .line 479
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 480
    invoke-virtual {p0}, Laurabuyfix/HubDialogs$CleanDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/high16 v2, 0x43b20000    # 356.0f

    .line 481
    invoke-static {v2}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v2

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v3, 0x42100000    # 36.0f

    invoke-static {v3}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, -0x2

    .line 482
    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    const/16 v1, 0x10

    .line 483
    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
