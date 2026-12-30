.class Laurabuyfix/OobeKit$2;
.super Ljava/lang/Object;
.source "OobeKit.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeKit;->mountOverlay(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Ljava/lang/Object;

.field final synthetic val$fAct:Landroid/app/Activity;

.field final synthetic val$mdl:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Laurabuyfix/OobeKit$2;->val$fAct:Landroid/app/Activity;

    iput-object p2, p0, Laurabuyfix/OobeKit$2;->val$mdl:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/OobeKit$2;->val$cb:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "overlay added on content root children="

    .line 113
    :try_start_2
    # getter for: Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;
    invoke-static {}, Laurabuyfix/OobeKit;->access$200()Laurabuyfix/OobeFlowView;

    move-result-object v1

    if-eqz v1, :cond_13

    # getter for: Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;
    invoke-static {}, Laurabuyfix/OobeKit;->access$200()Laurabuyfix/OobeFlowView;

    move-result-object v1

    invoke-virtual {v1}, Laurabuyfix/OobeFlowView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_13

    return-void

    .line 114
    :cond_13
    iget-object v1, p0, Laurabuyfix/OobeKit$2;->val$fAct:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const v2, 0x1020002

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_34

    .line 115
    iget-object v1, p0, Laurabuyfix/OobeKit$2;->val$fAct:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 116
    :cond_34
    new-instance v2, Laurabuyfix/OobeFlowView;

    iget-object v3, p0, Laurabuyfix/OobeKit$2;->val$fAct:Landroid/app/Activity;

    invoke-direct {v2, v3}, Laurabuyfix/OobeFlowView;-><init>(Landroid/content/Context;)V

    .line 117
    # setter for: Laurabuyfix/OobeKit;->sFlowView:Laurabuyfix/OobeFlowView;
    invoke-static {v2}, Laurabuyfix/OobeKit;->access$202(Laurabuyfix/OobeFlowView;)Laurabuyfix/OobeFlowView;

    .line 118
    iget-object v3, p0, Laurabuyfix/OobeKit$2;->val$mdl:Ljava/lang/Object;

    iget-object v4, p0, Laurabuyfix/OobeKit$2;->val$cb:Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Laurabuyfix/OobeFlowView;->bind(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 119
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    iget-object v2, p0, Laurabuyfix/OobeKit$2;->val$fAct:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v2, v0, v1}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_64
    .catchall {:try_start_2 .. :try_end_64} :catchall_65

    goto :goto_7a

    :catchall_65
    move-exception v0

    .line 122
    iget-object v1, p0, Laurabuyfix/OobeKit$2;->val$fAct:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "overlay post mount err "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    :goto_7a
    return-void
.end method
