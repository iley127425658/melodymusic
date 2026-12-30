.class Laurabuyfix/OobeConfetti$2$1;
.super Ljava/lang/Object;
.source "OobeConfetti.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeConfetti$2;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/OobeConfetti$2;


# direct methods
.method constructor <init>(Laurabuyfix/OobeConfetti$2;)V
    .registers 2

    .line 53
    iput-object p1, p0, Laurabuyfix/OobeConfetti$2$1;->this$1:Laurabuyfix/OobeConfetti$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 54
    iget-object v0, p0, Laurabuyfix/OobeConfetti$2$1;->this$1:Laurabuyfix/OobeConfetti$2;

    iget-object v0, v0, Laurabuyfix/OobeConfetti$2;->this$0:Laurabuyfix/OobeConfetti;

    # invokes: Laurabuyfix/OobeConfetti;->removeFromParent()V
    invoke-static {v0}, Laurabuyfix/OobeConfetti;->access$000(Laurabuyfix/OobeConfetti;)V

    return-void
.end method
