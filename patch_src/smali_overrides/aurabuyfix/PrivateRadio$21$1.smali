.class Laurabuyfix/PrivateRadio$21$1;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadio$21;

.field final synthetic val$fc:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadio$21;Ljava/lang/Integer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1650
    iput-object p1, p0, Laurabuyfix/PrivateRadio$21$1;->this$0:Laurabuyfix/PrivateRadio$21;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$21$1;->val$fc:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1652
    iget-object v0, p0, Laurabuyfix/PrivateRadio$21$1;->this$0:Laurabuyfix/PrivateRadio$21;

    iget-object v0, v0, Laurabuyfix/PrivateRadio$21;->val$urlStr:Ljava/lang/String;

    # getter for: Laurabuyfix/PrivateRadio;->sColorTargetArt:Ljava/lang/String;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$3600()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1653
    iget-object v0, p0, Laurabuyfix/PrivateRadio$21$1;->val$fc:Ljava/lang/Integer;

    # setter for: Laurabuyfix/PrivateRadio;->sSeedColor:Ljava/lang/Integer;
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->access$3702(Ljava/lang/Integer;)Ljava/lang/Integer;

    .line 1654
    # invokes: Laurabuyfix/PrivateRadio;->pushCardState()V
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$200()V

    :cond_16
    return-void
.end method
