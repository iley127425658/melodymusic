.class Laurabuyfix/UpdateDownloader$2;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpdateDownloader;->probeAndSort(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpdateDownloader;

.field final synthetic val$idx:I

.field final synthetic val$results:Ljava/util/List;

.field final synthetic val$u:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/UpdateDownloader;Ljava/lang/String;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 404
    iput-object p1, p0, Laurabuyfix/UpdateDownloader$2;->this$0:Laurabuyfix/UpdateDownloader;

    iput-object p2, p0, Laurabuyfix/UpdateDownloader$2;->val$u:Ljava/lang/String;

    iput p3, p0, Laurabuyfix/UpdateDownloader$2;->val$idx:I

    iput-object p4, p0, Laurabuyfix/UpdateDownloader$2;->val$results:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 406
    iget-object v0, p0, Laurabuyfix/UpdateDownloader$2;->this$0:Laurabuyfix/UpdateDownloader;

    iget-object v1, p0, Laurabuyfix/UpdateDownloader$2;->val$u:Ljava/lang/String;

    iget v2, p0, Laurabuyfix/UpdateDownloader$2;->val$idx:I

    invoke-static {v0, v1, v2}, Laurabuyfix/UpdateDownloader;->access$200(Laurabuyfix/UpdateDownloader;Ljava/lang/String;I)Laurabuyfix/UpdateDownloader$ProbeRes;

    move-result-object v0

    .line 407
    iget-boolean v1, v0, Laurabuyfix/UpdateDownloader$ProbeRes;->ok:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Laurabuyfix/UpdateDownloader$2;->val$results:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
