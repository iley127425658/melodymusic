.class Laurabuyfix/StreamTrialOpt$2;
.super Ljava/lang/Object;
.source "StreamTrialOpt.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/StreamTrialOpt;->shortlist(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dFinal:J

.field final synthetic val$uFinal:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Laurabuyfix/StreamTrialOpt$2;->val$uFinal:Ljava/lang/String;

    iput-wide p2, p0, Laurabuyfix/StreamTrialOpt$2;->val$dFinal:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 73
    :try_start_0
    iget-object v0, p0, Laurabuyfix/StreamTrialOpt$2;->val$uFinal:Ljava/lang/String;

    iget-wide v1, p0, Laurabuyfix/StreamTrialOpt$2;->val$dFinal:J

    # invokes: Laurabuyfix/StreamTrialOpt;->probeOne(Ljava/lang/String;J)V
    invoke-static {v0, v1, v2}, Laurabuyfix/StreamTrialOpt;->access$000(Ljava/lang/String;J)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    .line 74
    :catchall_7
    # getter for: Laurabuyfix/StreamTrialOpt;->PROBING:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-static {}, Laurabuyfix/StreamTrialOpt;->access$100()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/StreamTrialOpt$2;->val$uFinal:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
