.class Laurabuyfix/UpdateDownloader$5;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpdateDownloader;->downloadChunks(Ljava/lang/String;JLjava/io/File;Landroid/app/NotificationManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpdateDownloader;

.field final synthetic val$chunkFiles:[Ljava/io/File;

.field final synthetic val$doneBytes:[J

.field final synthetic val$errMsgs:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field final synthetic val$errors:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$idx:I

.field final synthetic val$rangesEnd:[J

.field final synthetic val$rangesStart:[J

.field final synthetic val$useUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/UpdateDownloader;[JI[J[JLjava/lang/String;[Ljava/io/File;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/ConcurrentLinkedQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 628
    iput-object p1, p0, Laurabuyfix/UpdateDownloader$5;->this$0:Laurabuyfix/UpdateDownloader;

    iput-object p2, p0, Laurabuyfix/UpdateDownloader$5;->val$rangesEnd:[J

    iput p3, p0, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    iput-object p4, p0, Laurabuyfix/UpdateDownloader$5;->val$rangesStart:[J

    iput-object p5, p0, Laurabuyfix/UpdateDownloader$5;->val$doneBytes:[J

    iput-object p6, p0, Laurabuyfix/UpdateDownloader$5;->val$useUrl:Ljava/lang/String;

    iput-object p7, p0, Laurabuyfix/UpdateDownloader$5;->val$chunkFiles:[Ljava/io/File;

    iput-object p8, p0, Laurabuyfix/UpdateDownloader$5;->val$errors:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p9, p0, Laurabuyfix/UpdateDownloader$5;->val$errMsgs:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 20

    move-object/from16 v1, p0

    .line 630
    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$rangesEnd:[J

    iget v2, v1, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    aget-wide v3, v0, v2

    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$rangesStart:[J

    aget-wide v5, v0, v2

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    .line 631
    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$doneBytes:[J

    aget-wide v5, v0, v2

    cmp-long v0, v5, v3

    if-ltz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    move-wide v14, v5

    :goto_0
    cmp-long v2, v14, v3

    if-gez v2, :cond_3

    const/4 v2, 0x3

    if-ge v0, v2, :cond_3

    .line 634
    iget-object v2, v1, Laurabuyfix/UpdateDownloader$5;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-static {v2}, Laurabuyfix/UpdateDownloader;->access$400(Laurabuyfix/UpdateDownloader;)Z

    move-result v2

    if-nez v2, :cond_3

    add-int/lit8 v2, v0, 0x1

    .line 637
    :try_start_0
    iget-object v7, v1, Laurabuyfix/UpdateDownloader$5;->this$0:Laurabuyfix/UpdateDownloader;

    iget-object v8, v1, Laurabuyfix/UpdateDownloader$5;->val$useUrl:Ljava/lang/String;

    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$rangesStart:[J

    iget v5, v1, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    aget-wide v9, v0, v5

    add-long/2addr v9, v14

    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$rangesEnd:[J

    aget-wide v11, v0, v5

    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$chunkFiles:[Ljava/io/File;

    aget-object v13, v0, v5

    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$doneBytes:[J

    move-object/from16 v16, v0

    move/from16 v17, v5

    move-wide/from16 v18, v3

    invoke-static/range {v7 .. v19}, Laurabuyfix/UpdateDownloader;->access$1300(Laurabuyfix/UpdateDownloader;Ljava/lang/String;JJLjava/io/File;J[JIJ)V

    .line 639
    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$doneBytes:[J

    iget v5, v1, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    aget-wide v14, v0, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 641
    iget-object v5, v1, Laurabuyfix/UpdateDownloader$5;->val$chunkFiles:[Ljava/io/File;

    iget v6, v1, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, v1, Laurabuyfix/UpdateDownloader$5;->val$chunkFiles:[Ljava/io/File;

    iget v6, v1, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    goto :goto_1

    :cond_1
    const-wide/16 v5, 0x0

    :goto_1
    move-wide v14, v5

    .line 642
    iget-object v5, v1, Laurabuyfix/UpdateDownloader$5;->val$doneBytes:[J

    iget v6, v1, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    aput-wide v14, v5, v6

    .line 643
    instance-of v0, v0, Laurabuyfix/UpdateDownloader$CancelledException;

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    :goto_2
    move v0, v2

    goto :goto_0

    .line 646
    :cond_3
    :goto_3
    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$doneBytes:[J

    iget v2, v1, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    aget-wide v5, v0, v2

    cmp-long v0, v5, v3

    if-gez v0, :cond_4

    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-static {v0}, Laurabuyfix/UpdateDownloader;->access$400(Laurabuyfix/UpdateDownloader;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 647
    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$errors:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 648
    iget-object v0, v1, Laurabuyfix/UpdateDownloader$5;->val$errMsgs:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "chunk "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Laurabuyfix/UpdateDownloader$5;->val$idx:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " incomplete"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :cond_4
    return-void
.end method
