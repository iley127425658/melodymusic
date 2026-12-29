.class Laurabuyfix/CheckUpdateUi$5;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Laurabuyfix/GhUpdater$CheckCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->startCheckUi(Landroid/content/Context;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 261
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$5;->val$body:Landroid/widget/LinearLayout;

    iput-object p2, p0, Laurabuyfix/CheckUpdateUi$5;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V
    .locals 1

    .line 264
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object v0

    .line 265
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->access$400(Landroid/app/Dialog;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$5;->val$body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_3

    .line 267
    iget-object p2, p1, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    if-eqz p2, :cond_1

    iget-object p2, p1, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    invoke-static {p2}, Laurabuyfix/CheckUpdateUi;->access$502(Ljava/lang/String;)Ljava/lang/String;

    .line 268
    :cond_1
    iget-boolean p2, p1, Laurabuyfix/GhUpdater$Info;->newer:Z

    if-eqz p2, :cond_2

    .line 269
    iget-object p2, p0, Laurabuyfix/CheckUpdateUi$5;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$5;->val$body:Landroid/widget/LinearLayout;

    invoke-static {p2, v0, p1}, Laurabuyfix/CheckUpdateUi;->access$600(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    goto :goto_0

    .line 271
    :cond_2
    iget-object p2, p0, Laurabuyfix/CheckUpdateUi$5;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$5;->val$body:Landroid/widget/LinearLayout;

    invoke-static {p2, v0, p1}, Laurabuyfix/CheckUpdateUi;->access$700(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    goto :goto_0

    .line 274
    :cond_3
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$5;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$5;->val$body:Landroid/widget/LinearLayout;

    invoke-static {p1, v0, p2}, Laurabuyfix/CheckUpdateUi;->access$800(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method
