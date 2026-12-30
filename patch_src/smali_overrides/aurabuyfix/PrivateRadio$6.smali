.class Laurabuyfix/PrivateRadio$6;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->startOrToggle()V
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

    .line 231
    iput-wide p1, p0, Laurabuyfix/PrivateRadio$6;->val$reqId:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const/4 v0, 0x0

    .line 234
    :try_start_1
    # invokes: Laurabuyfix/PrivateRadio;->pickSeed()Laurabuyfix/PrivateRadio$SongRef;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$300()Laurabuyfix/PrivateRadio$SongRef;

    move-result-object v1

    if-nez v1, :cond_2b

    .line 236
    # getter for: Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$400()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_38

    .line 237
    :try_start_c
    iget-wide v2, p0, Laurabuyfix/PrivateRadio$6;->val$reqId:J

    # getter for: Laurabuyfix/PrivateRadio;->sStartReqId:J
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$500()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_18

    monitor-exit v1

    return-void

    .line 238
    :cond_18
    # setter for: Laurabuyfix/PrivateRadio;->sBusy:Z
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->access$602(Z)Z

    .line 239
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_28

    .line 240
    :try_start_1c
    # invokes: Laurabuyfix/PrivateRadio;->cancelStartTimeout()V
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$700()V

    .line 241
    const-string v1, "\u672c\u5730\u559c\u6b22\u6b4c\u5355\u91cc\u8fd8\u6ca1\u6709\u53ef\u7528\u7684\u539f\u7248\u6b4c\u66f2"

    # invokes: Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V
    invoke-static {v1}, Laurabuyfix/PrivateRadio;->access$800(Ljava/lang/String;)V

    .line 242
    # invokes: Laurabuyfix/PrivateRadio;->pushCardState()V
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$200()V
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_38

    return-void

    :catchall_28
    move-exception v2

    .line 239
    :try_start_29
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    :try_start_2a
    throw v2

    .line 245
    :cond_2b
    # invokes: Laurabuyfix/PrivateRadio;->buildBatch(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    invoke-static {v0, v1, v1}, Laurabuyfix/PrivateRadio;->access$900(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v2

    .line 246
    new-instance v3, Laurabuyfix/PrivateRadio$6$1;

    invoke-direct {v3, p0, v1, v2}, Laurabuyfix/PrivateRadio$6$1;-><init>(Laurabuyfix/PrivateRadio$6;Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V

    # invokes: Laurabuyfix/PrivateRadio;->ui(Ljava/lang/Runnable;)V
    invoke-static {v3}, Laurabuyfix/PrivateRadio;->access$1200(Ljava/lang/Runnable;)V
    :try_end_37
    .catchall {:try_start_2a .. :try_end_37} :catchall_38

    goto :goto_51

    .line 255
    :catchall_38
    # getter for: Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$400()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 256
    :try_start_3d
    iget-wide v2, p0, Laurabuyfix/PrivateRadio$6;->val$reqId:J

    # getter for: Laurabuyfix/PrivateRadio;->sStartReqId:J
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$500()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_4a

    # setter for: Laurabuyfix/PrivateRadio;->sBusy:Z
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->access$602(Z)Z

    .line 257
    :cond_4a
    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_3d .. :try_end_4b} :catchall_52

    .line 258
    # invokes: Laurabuyfix/PrivateRadio;->cancelStartTimeout()V
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$700()V

    .line 259
    # invokes: Laurabuyfix/PrivateRadio;->pushCardState()V
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$200()V

    :goto_51
    return-void

    :catchall_52
    move-exception v0

    .line 257
    :try_start_53
    monitor-exit v1
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_52

    throw v0
.end method
