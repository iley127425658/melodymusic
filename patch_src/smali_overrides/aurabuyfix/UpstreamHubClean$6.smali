.class Laurabuyfix/UpstreamHubClean$6;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->renderGroup(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$fContent:Ljava/lang/Object;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 164
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$6;->val$title:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/UpstreamHubClean$6;->val$fContent:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/UpstreamHubClean$6;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 166
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->access$700()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/UpstreamHubClean$6;->val$title:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/UpstreamHubClean$6;->val$fContent:Ljava/lang/Object;

    iget-object v3, p0, Laurabuyfix/UpstreamHubClean$6;->val$composer:Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
