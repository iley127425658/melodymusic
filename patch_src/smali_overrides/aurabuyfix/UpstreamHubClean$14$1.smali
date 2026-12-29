.class Laurabuyfix/UpstreamHubClean$14$1;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UpstreamHubClean$14;


# direct methods
.method constructor <init>(Laurabuyfix/UpstreamHubClean$14;)V
    .locals 0

    .line 276
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$14$1;->this$0:Laurabuyfix/UpstreamHubClean$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 278
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 279
    :goto_0
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->access$800()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/UpstreamHubClean$14$1;->this$0:Laurabuyfix/UpstreamHubClean$14;

    iget-object v1, v1, Laurabuyfix/UpstreamHubClean$14;->val$st:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->access$900()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/UpstreamHubClean$14$1;->this$0:Laurabuyfix/UpstreamHubClean$14;

    iget-object v1, v1, Laurabuyfix/UpstreamHubClean$14;->val$rowId:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    :try_start_0
    iget-object v0, p0, Laurabuyfix/UpstreamHubClean$14$1;->this$0:Laurabuyfix/UpstreamHubClean$14;

    iget-object v0, v0, Laurabuyfix/UpstreamHubClean$14;->val$writer:Laurabuyfix/UpstreamHubClean$Writer;

    invoke-interface {v0, p1}, Laurabuyfix/UpstreamHubClean$Writer;->write(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->access$800()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/UpstreamHubClean$14$1;->this$0:Laurabuyfix/UpstreamHubClean$14;

    iget-object v1, v1, Laurabuyfix/UpstreamHubClean$14;->val$st:Ljava/lang/Object;

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    :goto_1
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
