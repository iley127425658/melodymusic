.class Laurabuyfix/UpdateDownloader$6;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpdateDownloader;->notifyProgressCallback(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpdateDownloader;

.field final synthetic val$dl:J

.field final synthetic val$l:Laurabuyfix/UpdateDownloader$Listener;

.field final synthetic val$pct:I

.field final synthetic val$phaseText:Ljava/lang/String;

.field final synthetic val$spd:J

.field final synthetic val$tot:J


# direct methods
.method constructor <init>(Laurabuyfix/UpdateDownloader;Laurabuyfix/UpdateDownloader$Listener;JJIJLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1041
    iput-object p1, p0, Laurabuyfix/UpdateDownloader$6;->this$0:Laurabuyfix/UpdateDownloader;

    iput-object p2, p0, Laurabuyfix/UpdateDownloader$6;->val$l:Laurabuyfix/UpdateDownloader$Listener;

    iput-wide p3, p0, Laurabuyfix/UpdateDownloader$6;->val$dl:J

    iput-wide p5, p0, Laurabuyfix/UpdateDownloader$6;->val$tot:J

    iput p7, p0, Laurabuyfix/UpdateDownloader$6;->val$pct:I

    iput-wide p8, p0, Laurabuyfix/UpdateDownloader$6;->val$spd:J

    iput-object p10, p0, Laurabuyfix/UpdateDownloader$6;->val$phaseText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1043
    :try_start_0
    iget-object v0, p0, Laurabuyfix/UpdateDownloader$6;->val$l:Laurabuyfix/UpdateDownloader$Listener;

    iget-wide v1, p0, Laurabuyfix/UpdateDownloader$6;->val$dl:J

    iget-wide v3, p0, Laurabuyfix/UpdateDownloader$6;->val$tot:J

    iget v5, p0, Laurabuyfix/UpdateDownloader$6;->val$pct:I

    iget-wide v6, p0, Laurabuyfix/UpdateDownloader$6;->val$spd:J

    iget-object v8, p0, Laurabuyfix/UpdateDownloader$6;->val$phaseText:Ljava/lang/String;

    invoke-interface/range {v0 .. v8}, Laurabuyfix/UpdateDownloader$Listener;->onProgress(JJIJLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
