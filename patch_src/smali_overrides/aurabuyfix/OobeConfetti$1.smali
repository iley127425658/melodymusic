.class Laurabuyfix/OobeConfetti$1;
.super Ljava/lang/Object;
.source "OobeConfetti.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

    .line 48
    iput-object p1, p0, Laurabuyfix/OobeConfetti$1;->this$0:Laurabuyfix/OobeConfetti;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 49
    iget-object p1, p0, Laurabuyfix/OobeConfetti$1;->this$0:Laurabuyfix/OobeConfetti;

    invoke-virtual {p1}, Laurabuyfix/OobeConfetti;->invalidate()V

    return-void
.end method
