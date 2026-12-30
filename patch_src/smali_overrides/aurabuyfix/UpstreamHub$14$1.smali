.class Laurabuyfix/UpstreamHub$14$1;
.super Ljava/lang/Object;
.source "UpstreamHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHub$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpstreamHub$14;


# direct methods
.method constructor <init>(Laurabuyfix/UpstreamHub$14;)V
    .registers 2

    .line 148
    iput-object p1, p0, Laurabuyfix/UpstreamHub$14$1;->this$0:Laurabuyfix/UpstreamHub$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 148
    const-string v0, "listenbrainz_status"

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->statusText()Ljava/lang/String;

    move-result-object v1

    # invokes: Laurabuyfix/UpstreamHub;->refreshStrState(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1}, Laurabuyfix/UpstreamHub;->access$100(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
