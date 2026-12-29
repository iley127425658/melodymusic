.class Laurabuyfix/UpstreamHubClean$1$1;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/UpstreamHubClean$ItemBody;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean$1;->run(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpstreamHubClean$1;


# direct methods
.method constructor <init>(Laurabuyfix/UpstreamHubClean$1;)V
    .locals 0

    .line 107
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$1$1;->this$0:Laurabuyfix/UpstreamHubClean$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 108
    invoke-static {p1}, Laurabuyfix/UpstreamHubClean;->access$000(Ljava/lang/Object;)V

    return-void
.end method
