.class Laurabuyfix/UpstreamHub$1;
.super Ljava/lang/Object;
.source "UpstreamHub.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHub;->renderSettings(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$obj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 49
    iput-object p1, p0, Laurabuyfix/UpstreamHub$1;->val$obj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Laurabuyfix/UpstreamHub$1;->val$obj:Ljava/lang/Object;

    # invokes: Laurabuyfix/UpstreamHub;->renderInner(Ljava/lang/Object;)V
    invoke-static {v0}, Laurabuyfix/UpstreamHub;->access$000(Ljava/lang/Object;)V

    return-void
.end method
