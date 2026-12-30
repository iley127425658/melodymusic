.class Laurabuyfix/OobeConfetti$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "OobeConfetti.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeConfetti;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeConfetti;


# direct methods
.method constructor <init>(Laurabuyfix/OobeConfetti;)V
    .registers 2

    .line 51
    iput-object p1, p0, Laurabuyfix/OobeConfetti$2;->this$0:Laurabuyfix/OobeConfetti;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 53
    iget-object p1, p0, Laurabuyfix/OobeConfetti$2;->this$0:Laurabuyfix/OobeConfetti;

    new-instance v0, Laurabuyfix/OobeConfetti$2$1;

    invoke-direct {v0, p0}, Laurabuyfix/OobeConfetti$2$1;-><init>(Laurabuyfix/OobeConfetti$2;)V

    invoke-virtual {p1, v0}, Laurabuyfix/OobeConfetti;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
