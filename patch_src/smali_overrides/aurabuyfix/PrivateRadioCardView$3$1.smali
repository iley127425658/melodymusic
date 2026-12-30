.class Laurabuyfix/PrivateRadioCardView$3$1;
.super Ljava/lang/Object;
.source "PrivateRadioCardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadioCardView$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/PrivateRadioCardView$3;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadioCardView$3;)V
    .registers 2

    .line 457
    iput-object p1, p0, Laurabuyfix/PrivateRadioCardView$3$1;->this$1:Laurabuyfix/PrivateRadioCardView$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 458
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$3$1;->this$1:Laurabuyfix/PrivateRadioCardView$3;

    iget-object v0, v0, Laurabuyfix/PrivateRadioCardView$3;->this$0:Laurabuyfix/PrivateRadioCardView;

    # getter for: Laurabuyfix/PrivateRadioCardView;->attached:Z
    invoke-static {v0}, Laurabuyfix/PrivateRadioCardView;->access$100(Laurabuyfix/PrivateRadioCardView;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$3$1;->this$1:Laurabuyfix/PrivateRadioCardView$3;

    iget-object v0, v0, Laurabuyfix/PrivateRadioCardView$3;->this$0:Laurabuyfix/PrivateRadioCardView;

    # invokes: Laurabuyfix/PrivateRadioCardView;->syncSpin()V
    invoke-static {v0}, Laurabuyfix/PrivateRadioCardView;->access$200(Laurabuyfix/PrivateRadioCardView;)V

    :cond_11
    return-void
.end method
