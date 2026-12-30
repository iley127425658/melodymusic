.class Laurabuyfix/OobeFlowView$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "OobeFlowView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFlowView;->go(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFlowView;

.field final synthetic val$oldPage:Landroid/view/View;


# direct methods
.method constructor <init>(Laurabuyfix/OobeFlowView;Landroid/view/View;)V
    .registers 3

    .line 256
    iput-object p1, p0, Laurabuyfix/OobeFlowView$4;->this$0:Laurabuyfix/OobeFlowView;

    iput-object p2, p0, Laurabuyfix/OobeFlowView$4;->val$oldPage:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 258
    :try_start_0
    iget-object p1, p0, Laurabuyfix/OobeFlowView$4;->this$0:Laurabuyfix/OobeFlowView;

    iget-object v0, p0, Laurabuyfix/OobeFlowView$4;->val$oldPage:Landroid/view/View;

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->removeView(Landroid/view/View;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    :catchall_7
    return-void
.end method
