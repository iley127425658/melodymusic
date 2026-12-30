.class Laurabuyfix/UpstreamHubClean$16;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$r:Ljava/lang/Runnable;

.field final synthetic val$summary:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 309
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$16;->val$r:Ljava/lang/Runnable;

    iput-object p2, p0, Laurabuyfix/UpstreamHubClean$16;->val$title:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/UpstreamHubClean$16;->val$summary:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/UpstreamHubClean$16;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 311
    new-instance v0, Laurabuyfix/UpstreamHubClean$16$1;

    invoke-direct {v0, p0}, Laurabuyfix/UpstreamHubClean$16$1;-><init>(Laurabuyfix/UpstreamHubClean$16;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v5

    .line 317
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->access$1100()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/UpstreamHubClean$16;->val$title:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/UpstreamHubClean$16;->val$summary:Ljava/lang/String;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v6, p0, Laurabuyfix/UpstreamHubClean$16;->val$composer:Ljava/lang/Object;

    const/4 v4, 0x0

    .line 318
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v4, 0xc

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v4, 0x0

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 317
    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
