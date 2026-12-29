.class Laurabuyfix/DesignTokens$3;
.super Ljava/lang/Object;
.source "DesignTokens.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/DesignTokens;->doShowToast(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$shown:Landroid/view/View;

.field final synthetic val$wmf:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/WindowManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 893
    iput-object p1, p0, Laurabuyfix/DesignTokens$3;->val$shown:Landroid/view/View;

    iput-object p2, p0, Laurabuyfix/DesignTokens$3;->val$wmf:Landroid/view/WindowManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 897
    :try_start_0
    invoke-static {}, Laurabuyfix/DesignTokens;->access$300()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/DesignTokens$3;->val$shown:Landroid/view/View;

    if-eq v0, v1, :cond_0

    return-void

    .line 898
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/DesignTokens;->animationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 899
    iget-object v0, p0, Laurabuyfix/DesignTokens$3;->val$shown:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-static {}, Laurabuyfix/DesignTokens;->access$000()Landroid/view/animation/PathInterpolator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 901
    :cond_1
    invoke-static {}, Laurabuyfix/DesignTokens;->access$400()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Laurabuyfix/DesignTokens$3$1;

    invoke-direct {v1, p0}, Laurabuyfix/DesignTokens$3$1;-><init>(Laurabuyfix/DesignTokens$3;)V

    .line 909
    iget-object v2, p0, Laurabuyfix/DesignTokens$3;->val$shown:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/DesignTokens;->animationsEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-wide/16 v2, 0xa0

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x0

    .line 901
    :goto_0
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
