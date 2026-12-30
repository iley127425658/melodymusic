.class Laurabuyfix/HubDialogs$2$1;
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

.field final synthetic val$cursor:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$doneCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$okCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$q:Ljava/lang/String;

.field final synthetic val$targets:Ljava/util/List;

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$2;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/util/List;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Laurabuyfix/HubDialogs$2$1;->this$0:Laurabuyfix/HubDialogs$2;

    iput-object p2, p0, Laurabuyfix/HubDialogs$2$1;->val$cursor:Ljava/util/concurrent/atomic/AtomicInteger;

    iput p3, p0, Laurabuyfix/HubDialogs$2$1;->val$total:I

    iput-object p4, p0, Laurabuyfix/HubDialogs$2$1;->val$targets:Ljava/util/List;

    iput-object p5, p0, Laurabuyfix/HubDialogs$2$1;->val$q:Ljava/lang/String;

    iput-object p6, p0, Laurabuyfix/HubDialogs$2$1;->val$okCount:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p7, p0, Laurabuyfix/HubDialogs$2$1;->val$doneCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 163
    :goto_0
    iget-object v0, p0, Laurabuyfix/HubDialogs$2$1;->val$cursor:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    .line 164
    iget v1, p0, Laurabuyfix/HubDialogs$2$1;->val$total:I

    if-lt v0, v1, :cond_0

    return-void

    .line 165
    :cond_0
    iget-object v1, p0, Laurabuyfix/HubDialogs$2$1;->val$targets:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 166
    aget-object v2, v0, v1

    const/4 v3, 0x1

    aget-object v3, v0, v3

    const/4 v4, 0x2

    aget-object v4, v0, v4

    const/4 v5, 0x3

    aget-object v5, v0, v5

    const/4 v6, 0x4

    aget-object v6, v0, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const/4 v8, 0x5

    aget-object v8, v0, v8

    iget-object v9, p0, Laurabuyfix/HubDialogs$2$1;->val$q:Ljava/lang/String;

    invoke-static/range {v2 .. v9}, Laurabuyfix/QqDownloadHub;->downloadOne(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)Laurabuyfix/QqDownloadHub$DownloadResult;

    move-result-object v0

    .line 167
    iget-boolean v2, v0, Laurabuyfix/QqDownloadHub$DownloadResult;->ok:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Laurabuyfix/HubDialogs$2$1;->val$okCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 168
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, v0, Laurabuyfix/QqDownloadHub$DownloadResult;->ok:Z

    if-eqz v3, :cond_2

    const-string v3, "\u2713"

    goto :goto_1

    :cond_2
    const-string v3, "\u2717"

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Laurabuyfix/QqDownloadHub$DownloadResult;->fileName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Laurabuyfix/QqDownloadHub$DownloadResult;->message:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 169
    iget-object v2, p0, Laurabuyfix/HubDialogs$2$1;->this$0:Laurabuyfix/HubDialogs$2;

    iget-object v2, v2, Laurabuyfix/HubDialogs$2;->val$logBuf:Ljava/lang/StringBuilder;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Laurabuyfix/HubDialogs$2$1;->this$0:Laurabuyfix/HubDialogs$2;

    iget-object v3, v3, Laurabuyfix/HubDialogs$2;->val$logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 170
    iget-object v0, p0, Laurabuyfix/HubDialogs$2$1;->val$doneCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 172
    iget-object v2, p0, Laurabuyfix/HubDialogs$2$1;->this$0:Laurabuyfix/HubDialogs$2;

    iget-object v3, v2, Laurabuyfix/HubDialogs$2;->val$logBuf:Ljava/lang/StringBuilder;

    monitor-enter v3

    .line 173
    :try_start_1
    iget-object v2, p0, Laurabuyfix/HubDialogs$2$1;->this$0:Laurabuyfix/HubDialogs$2;

    iget-object v2, v2, Laurabuyfix/HubDialogs$2;->val$logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 174
    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 175
    new-instance v4, Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u8fdb\u5ea6 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Laurabuyfix/HubDialogs$2$1;->val$total:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u6210\u529f "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Laurabuyfix/HubDialogs$2$1;->val$okCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 176
    array-length v0, v2

    add-int/lit8 v0, v0, -0xc

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_2
    array-length v1, v2

    if-ge v0, v1, :cond_3

    aget-object v1, v2, v0

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 177
    :cond_3
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 178
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 179
    new-instance v1, Laurabuyfix/HubDialogs$2$1$1;

    invoke-direct {v1, p0, v0}, Laurabuyfix/HubDialogs$2$1$1;-><init>(Laurabuyfix/HubDialogs$2$1;Ljava/lang/String;)V

    invoke-static {v1}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 178
    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    .line 169
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method
