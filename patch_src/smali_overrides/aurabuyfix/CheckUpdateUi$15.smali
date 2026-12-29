.class Laurabuyfix/CheckUpdateUi$15;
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


# instance fields
.field final synthetic val$body:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$info:Laurabuyfix/GhUpdater$Info;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 575
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$15;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/CheckUpdateUi$15;->val$body:Landroid/widget/LinearLayout;

    iput-object p3, p0, Laurabuyfix/CheckUpdateUi$15;->val$info:Laurabuyfix/GhUpdater$Info;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 577
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$15;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$15;->val$body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$15;->val$info:Laurabuyfix/GhUpdater$Info;

    invoke-static {p1, v0, v1}, Laurabuyfix/CheckUpdateUi;->access$1000(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method
