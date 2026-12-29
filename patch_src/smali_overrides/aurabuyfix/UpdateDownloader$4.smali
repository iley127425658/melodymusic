.class Laurabuyfix/UpdateDownloader$4;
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

.field final synthetic val$doneBytes:[J

.field final synthetic val$lastSampleDone:[J

.field final synthetic val$lastSampleTime:[J

.field final synthetic val$nm:Landroid/app/NotificationManager;

.field final synthetic val$stopReporter:[Z

.field final synthetic val$totalSize:J


# direct methods
.method constructor <init>(Laurabuyfix/UpdateDownloader;[Z[J[J[JJLandroid/app/NotificationManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 583
    iput-object p1, p0, Laurabuyfix/UpdateDownloader$4;->this$0:Laurabuyfix/UpdateDownloader;

    iput-object p2, p0, Laurabuyfix/UpdateDownloader$4;->val$stopReporter:[Z

    iput-object p3, p0, Laurabuyfix/UpdateDownloader$4;->val$doneBytes:[J

    iput-object p4, p0, Laurabuyfix/UpdateDownloader$4;->val$lastSampleTime:[J

    iput-object p5, p0, Laurabuyfix/UpdateDownloader$4;->val$lastSampleDone:[J

    iput-wide p6, p0, Laurabuyfix/UpdateDownloader$4;->val$totalSize:J

    iput-object p8, p0, Laurabuyfix/UpdateDownloader$4;->val$nm:Landroid/app/NotificationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    .line 586
    :goto_0
    iget-object v5, v0, Laurabuyfix/UpdateDownloader$4;->val$stopReporter:[Z

    const/4 v6, 0x0

    aget-boolean v5, v5, v6

    if-nez v5, :cond_2

    iget-object v5, v0, Laurabuyfix/UpdateDownloader$4;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-static {v5}, Laurabuyfix/UpdateDownloader;->access$400(Laurabuyfix/UpdateDownloader;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 587
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 588
    iget-object v5, v0, Laurabuyfix/UpdateDownloader$4;->val$doneBytes:[J

    invoke-static {v5}, Laurabuyfix/UpdateDownloader;->access$500([J)J

    move-result-wide v10

    .line 589
    iget-object v5, v0, Laurabuyfix/UpdateDownloader$4;->val$lastSampleTime:[J

    aget-wide v12, v5, v6

    sub-long v12, v7, v12

    const-wide/16 v14, 0x15e

    cmp-long v9, v12, v14

    if-ltz v9, :cond_1

    .line 591
    iget-object v9, v0, Laurabuyfix/UpdateDownloader$4;->val$lastSampleDone:[J

    aget-wide v14, v9, v6

    sub-long v14, v10, v14

    const-wide/16 v16, 0x3e8

    mul-long v14, v14, v16

    div-long/2addr v14, v12

    cmp-long v12, v14, v1

    if-gez v12, :cond_0

    move-wide v14, v1

    .line 593
    :cond_0
    aput-wide v10, v9, v6

    .line 594
    aput-wide v7, v5, v6

    .line 595
    iget-object v5, v0, Laurabuyfix/UpdateDownloader$4;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-static {v5, v14, v15}, Laurabuyfix/UpdateDownloader;->access$602(Laurabuyfix/UpdateDownloader;J)J

    .line 596
    iget-object v5, v0, Laurabuyfix/UpdateDownloader$4;->this$0:Laurabuyfix/UpdateDownloader;

    iget-wide v12, v0, Laurabuyfix/UpdateDownloader$4;->val$totalSize:J

    invoke-static {v5, v12, v13}, Laurabuyfix/UpdateDownloader;->access$702(Laurabuyfix/UpdateDownloader;J)J

    .line 597
    iget-object v5, v0, Laurabuyfix/UpdateDownloader$4;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-static {v5, v10, v11}, Laurabuyfix/UpdateDownloader;->access$802(Laurabuyfix/UpdateDownloader;J)J

    const-wide/16 v5, 0x64

    mul-long/2addr v5, v10

    const-wide/16 v12, 0x1

    .line 598
    iget-wide v1, v0, Laurabuyfix/UpdateDownloader$4;->val$totalSize:J

    invoke-static {v12, v13, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    div-long/2addr v5, v1

    const-wide/16 v1, 0x63

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 599
    iget-object v2, v0, Laurabuyfix/UpdateDownloader$4;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-static {v2, v1}, Laurabuyfix/UpdateDownloader;->access$902(Laurabuyfix/UpdateDownloader;I)I

    .line 600
    iget-object v2, v0, Laurabuyfix/UpdateDownloader$4;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-static {v2}, Laurabuyfix/UpdateDownloader;->access$1000(Laurabuyfix/UpdateDownloader;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Laurabuyfix/UpdateDownloader;->access$1100(Laurabuyfix/UpdateDownloader;Ljava/lang/String;)V

    sub-long v5, v7, v3

    const-wide/16 v12, 0x258

    cmp-long v2, v5, v12

    if-ltz v2, :cond_1

    .line 602
    iget-object v9, v0, Laurabuyfix/UpdateDownloader$4;->this$0:Laurabuyfix/UpdateDownloader;

    iget-wide v12, v0, Laurabuyfix/UpdateDownloader$4;->val$totalSize:J

    invoke-static {v9}, Laurabuyfix/UpdateDownloader;->access$1000(Laurabuyfix/UpdateDownloader;)Ljava/lang/String;

    move-result-object v17

    iget-object v2, v0, Laurabuyfix/UpdateDownloader$4;->val$nm:Landroid/app/NotificationManager;

    move-wide v3, v14

    move v14, v1

    move-wide v15, v3

    move-object/from16 v18, v2

    invoke-static/range {v9 .. v18}, Laurabuyfix/UpdateDownloader;->access$1200(Laurabuyfix/UpdateDownloader;JJIJLjava/lang/String;Landroid/app/NotificationManager;)V

    move-wide v3, v7

    :cond_1
    const-wide/16 v1, 0x12c

    .line 606
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v1, 0x0

    goto/16 :goto_0

    :catchall_0
    :cond_2
    return-void
.end method
