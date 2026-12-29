.class Laurabuyfix/UpdateDownloader$7;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpdateDownloader;->postDone(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpdateDownloader;

.field final synthetic val$f:Ljava/io/File;

.field final synthetic val$l:Laurabuyfix/UpdateDownloader$Listener;


# direct methods
.method constructor <init>(Laurabuyfix/UpdateDownloader;Laurabuyfix/UpdateDownloader$Listener;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1051
    iput-object p1, p0, Laurabuyfix/UpdateDownloader$7;->this$0:Laurabuyfix/UpdateDownloader;

    iput-object p2, p0, Laurabuyfix/UpdateDownloader$7;->val$l:Laurabuyfix/UpdateDownloader$Listener;

    iput-object p3, p0, Laurabuyfix/UpdateDownloader$7;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1053
    :try_start_0
    iget-object v0, p0, Laurabuyfix/UpdateDownloader$7;->val$l:Laurabuyfix/UpdateDownloader$Listener;

    iget-object v1, p0, Laurabuyfix/UpdateDownloader$7;->val$f:Ljava/io/File;

    invoke-interface {v0, v1}, Laurabuyfix/UpdateDownloader$Listener;->onDone(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
