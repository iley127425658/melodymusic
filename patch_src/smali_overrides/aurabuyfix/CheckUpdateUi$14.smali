.class Laurabuyfix/CheckUpdateUi$14;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->showDownloadFailed(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 566
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 568
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method
