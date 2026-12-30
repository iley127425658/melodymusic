.class Laurabuyfix/PrivateRadioCardView$2;
.super Ljava/lang/Object;
.source "PrivateRadioCardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/PrivateRadioCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadioCardView;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadioCardView;)V
    .registers 2

    .line 450
    iput-object p1, p0, Laurabuyfix/PrivateRadioCardView$2;->this$0:Laurabuyfix/PrivateRadioCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 452
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$2;->this$0:Laurabuyfix/PrivateRadioCardView;

    # getter for: Laurabuyfix/PrivateRadioCardView;->attached:Z
    invoke-static {v0}, Laurabuyfix/PrivateRadioCardView;->access$100(Laurabuyfix/PrivateRadioCardView;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$2;->this$0:Laurabuyfix/PrivateRadioCardView;

    # invokes: Laurabuyfix/PrivateRadioCardView;->syncSpin()V
    invoke-static {v0}, Laurabuyfix/PrivateRadioCardView;->access$200(Laurabuyfix/PrivateRadioCardView;)V

    :cond_d
    return-void
.end method
