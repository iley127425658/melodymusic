.class Laurabuyfix/HubDialogs$2$2;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/HubDialogs$2;

.field final synthetic val$doneCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$okCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$2;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/util/concurrent/atomic/AtomicInteger;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Laurabuyfix/HubDialogs$2$2;->this$0:Laurabuyfix/HubDialogs$2;

    iput-object p2, p0, Laurabuyfix/HubDialogs$2$2;->val$doneCount:Ljava/util/concurrent/atomic/AtomicInteger;

    iput p3, p0, Laurabuyfix/HubDialogs$2$2;->val$total:I

    iput-object p4, p0, Laurabuyfix/HubDialogs$2$2;->val$okCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 186
    :goto_0
    iget-object v0, p0, Laurabuyfix/HubDialogs$2$2;->val$doneCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p0, Laurabuyfix/HubDialogs$2$2;->val$total:I

    if-ge v0, v1, :cond_0

    const-wide/16 v0, 0x12c

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 187
    :catch_0
    :cond_0
    new-instance v0, Laurabuyfix/HubDialogs$2$2$1;

    invoke-direct {v0, p0}, Laurabuyfix/HubDialogs$2$2$1;-><init>(Laurabuyfix/HubDialogs$2$2;)V

    invoke-static {v0}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V

    return-void
.end method
