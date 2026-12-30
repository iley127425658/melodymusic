.class Laurabuyfix/UpstreamHubClean$17;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->makeJ21(ILaurabuyfix/UpstreamHubClean$ItemBody;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Laurabuyfix/UpstreamHubClean$ItemBody;


# direct methods
.method constructor <init>(Laurabuyfix/UpstreamHubClean$ItemBody;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 324
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$17;->val$body:Laurabuyfix/UpstreamHubClean$ItemBody;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 326
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    .line 327
    const-string v0, "d"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p3, :cond_1

    array-length v0, p3

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 328
    invoke-static {p3}, Laurabuyfix/UpstreamHubClean;->access$1200([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 330
    :try_start_0
    iget-object p2, p0, Laurabuyfix/UpstreamHubClean$17;->val$body:Laurabuyfix/UpstreamHubClean$ItemBody;

    invoke-interface {p2, p1}, Laurabuyfix/UpstreamHubClean$ItemBody;->run(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 332
    :catchall_0
    :cond_0
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->access$1300()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 334
    :cond_1
    const-string v0, "equals"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p2, 0x0

    if-eqz p3, :cond_2

    array-length v0, p3

    if-lez v0, :cond_2

    aget-object p3, p3, p2

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    :goto_0
    if-ne p1, p3, :cond_3

    const/4 p2, 0x1

    :cond_3
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 335
    :cond_4
    const-string p3, "hashCode"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 336
    :cond_5
    const-string p1, "toString"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "UpstreamHubCleanGroupLambda"

    return-object p1

    .line 337
    :cond_6
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->access$1300()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
