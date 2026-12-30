.class Laurabuyfix/UpstreamHubClean$16$1;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpstreamHubClean$16;


# direct methods
.method constructor <init>(Laurabuyfix/UpstreamHubClean$16;)V
    .locals 0

    .line 311
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$16$1;->this$0:Laurabuyfix/UpstreamHubClean$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 313
    :try_start_0
    iget-object v0, p0, Laurabuyfix/UpstreamHubClean$16$1;->this$0:Laurabuyfix/UpstreamHubClean$16;

    iget-object v0, v0, Laurabuyfix/UpstreamHubClean$16;->val$r:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 314
    :catchall_0
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
