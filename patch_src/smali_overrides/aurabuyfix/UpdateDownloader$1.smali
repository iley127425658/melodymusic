.class Laurabuyfix/UpdateDownloader$1;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpdateDownloader;->startBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpdateDownloader;


# direct methods
.method constructor <init>(Laurabuyfix/UpdateDownloader;)V
    .locals 0

    .line 180
    iput-object p1, p0, Laurabuyfix/UpdateDownloader$1;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 181
    iget-object v0, p0, Laurabuyfix/UpdateDownloader$1;->this$0:Laurabuyfix/UpdateDownloader;

    invoke-static {v0}, Laurabuyfix/UpdateDownloader;->access$000(Laurabuyfix/UpdateDownloader;)V

    return-void
.end method
