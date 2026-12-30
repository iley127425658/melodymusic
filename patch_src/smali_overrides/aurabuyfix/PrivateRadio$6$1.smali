.class Laurabuyfix/PrivateRadio$6$1;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadio$6;

.field final synthetic val$batch:Ljava/util/List;

.field final synthetic val$seed:Laurabuyfix/PrivateRadio$SongRef;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadio$6;Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Laurabuyfix/PrivateRadio$6$1;->this$0:Laurabuyfix/PrivateRadio$6;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$6$1;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    iput-object p3, p0, Laurabuyfix/PrivateRadio$6$1;->val$batch:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 248
    iget-object v0, p0, Laurabuyfix/PrivateRadio$6$1;->this$0:Laurabuyfix/PrivateRadio$6;

    iget-wide v0, v0, Laurabuyfix/PrivateRadio$6;->val$reqId:J

    # getter for: Laurabuyfix/PrivateRadio;->sStartReqId:J
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$500()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_d

    return-void

    .line 249
    :cond_d
    # getter for: Laurabuyfix/PrivateRadio;->sBusy:Z
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$600()Z

    move-result v0

    if-eqz v0, :cond_24

    # getter for: Laurabuyfix/PrivateRadio;->sActive:Z
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$1000()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_24

    .line 250
    :cond_1a
    # invokes: Laurabuyfix/PrivateRadio;->cancelStartTimeout()V
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$700()V

    .line 251
    iget-object v0, p0, Laurabuyfix/PrivateRadio$6$1;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    iget-object v1, p0, Laurabuyfix/PrivateRadio$6$1;->val$batch:Ljava/util/List;

    # invokes: Laurabuyfix/PrivateRadio;->applyInitialBatch(Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->access$1100(Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V

    :cond_24
    :goto_24
    return-void
.end method
