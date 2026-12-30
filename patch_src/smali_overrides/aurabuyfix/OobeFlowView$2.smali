.class Laurabuyfix/OobeFlowView$2;
.super Ljava/lang/Object;
.source "OobeFlowView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFlowView;->buildComplete()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFlowView;

.field final synthetic val$confetti:Laurabuyfix/OobeConfetti;


# direct methods
.method constructor <init>(Laurabuyfix/OobeFlowView;Laurabuyfix/OobeConfetti;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 188
    iput-object p1, p0, Laurabuyfix/OobeFlowView$2;->this$0:Laurabuyfix/OobeFlowView;

    iput-object p2, p0, Laurabuyfix/OobeFlowView$2;->val$confetti:Laurabuyfix/OobeConfetti;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 189
    iget-object v0, p0, Laurabuyfix/OobeFlowView$2;->val$confetti:Laurabuyfix/OobeConfetti;

    invoke-virtual {v0}, Laurabuyfix/OobeConfetti;->start()V

    return-void
.end method
