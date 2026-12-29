.class Laurabuyfix/UpstreamHubClean$1;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/UpstreamHubClean$ItemBody;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->render(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 107
    new-instance v0, Laurabuyfix/UpstreamHubClean$1$1;

    invoke-direct {v0, p0}, Laurabuyfix/UpstreamHubClean$1$1;-><init>(Laurabuyfix/UpstreamHubClean$1;)V

    const v1, 0x5b22001

    const-string v2, "\u64ad\u653e\u4e0e\u961f\u5217"

    invoke-static {p1, v1, v2, v0}, Laurabuyfix/UpstreamHubClean;->access$100(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V

    .line 110
    new-instance v0, Laurabuyfix/UpstreamHubClean$1$2;

    invoke-direct {v0, p0}, Laurabuyfix/UpstreamHubClean$1$2;-><init>(Laurabuyfix/UpstreamHubClean$1;)V

    const v1, 0x5b22002

    const-string v2, "\u6b4c\u8bcd\u4e0e\u4f34\u542c"

    invoke-static {p1, v1, v2, v0}, Laurabuyfix/UpstreamHubClean;->access$100(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V

    .line 113
    new-instance v0, Laurabuyfix/UpstreamHubClean$1$3;

    invoke-direct {v0, p0}, Laurabuyfix/UpstreamHubClean$1$3;-><init>(Laurabuyfix/UpstreamHubClean$1;)V

    const v1, 0x5b22003

    const-string v2, "\u97f3\u6e90\u4e0e\u767b\u5f55"

    invoke-static {p1, v1, v2, v0}, Laurabuyfix/UpstreamHubClean;->access$100(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V

    .line 116
    new-instance v0, Laurabuyfix/UpstreamHubClean$1$4;

    invoke-direct {v0, p0}, Laurabuyfix/UpstreamHubClean$1$4;-><init>(Laurabuyfix/UpstreamHubClean$1;)V

    const v1, 0x5b22004

    const-string v2, "\u5916\u89c2\u4e0e\u52a8\u6548"

    invoke-static {p1, v1, v2, v0}, Laurabuyfix/UpstreamHubClean;->access$100(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V

    .line 119
    new-instance v0, Laurabuyfix/UpstreamHubClean$1$5;

    invoke-direct {v0, p0}, Laurabuyfix/UpstreamHubClean$1$5;-><init>(Laurabuyfix/UpstreamHubClean$1;)V

    const v1, 0x5b22005

    const-string v2, "\u6df7\u97f3\u4e0e\u97f3\u6548"

    invoke-static {p1, v1, v2, v0}, Laurabuyfix/UpstreamHubClean;->access$100(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V

    return-void
.end method
