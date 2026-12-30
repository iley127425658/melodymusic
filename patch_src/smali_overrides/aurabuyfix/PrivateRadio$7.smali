.class Laurabuyfix/PrivateRadio$7;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->scheduleStartTimeout(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$reqId:J


# direct methods
.method constructor <init>(J)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 268
    iput-wide p1, p0, Laurabuyfix/PrivateRadio$7;->val$reqId:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 270
    # getter for: Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$400()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 271
    :try_start_5
    iget-wide v1, p0, Laurabuyfix/PrivateRadio$7;->val$reqId:J

    # getter for: Laurabuyfix/PrivateRadio;->sStartReqId:J
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$500()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_34

    # getter for: Laurabuyfix/PrivateRadio;->sBusy:Z
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$600()Z

    move-result v1

    if-eqz v1, :cond_34

    # getter for: Laurabuyfix/PrivateRadio;->sActive:Z
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$1000()Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_34

    :cond_1c
    const/4 v1, 0x0

    .line 272
    # setter for: Laurabuyfix/PrivateRadio;->sBusy:Z
    invoke-static {v1}, Laurabuyfix/PrivateRadio;->access$602(Z)Z

    .line 273
    # setter for: Laurabuyfix/PrivateRadio;->sGenerating:Z
    invoke-static {v1}, Laurabuyfix/PrivateRadio;->access$1302(Z)Z

    .line 274
    # operator++ for: Laurabuyfix/PrivateRadio;->sStartReqId:J
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$508()J

    .line 275
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_36

    const/4 v0, 0x0

    .line 276
    # setter for: Laurabuyfix/PrivateRadio;->sTimeoutRunnable:Ljava/lang/Runnable;
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->access$1402(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 277
    const-string v0, "\u6682\u65f6\u6ca1\u627e\u5230\u76f8\u4f3c\u6b4c\u66f2"

    # invokes: Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->access$800(Ljava/lang/String;)V

    .line 278
    # invokes: Laurabuyfix/PrivateRadio;->pushCardState()V
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$200()V

    return-void

    .line 271
    :cond_34
    :goto_34
    :try_start_34
    monitor-exit v0

    return-void

    :catchall_36
    move-exception v1

    .line 275
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_36

    throw v1
.end method
