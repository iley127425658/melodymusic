.class Laurabuyfix/PageReqCache$1;
.super Ljava/lang/Object;
.source "PageReqCache.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PageReqCache;->getHq4(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$ep:Ljava/lang/String;

.field final synthetic val$flag:Z

.field final synthetic val$params:Ljava/util/Map;

.field final synthetic val$repo:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    iput-object p1, p0, Laurabuyfix/PageReqCache$1;->val$repo:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/PageReqCache$1;->val$ep:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/PageReqCache$1;->val$params:Ljava/util/Map;

    iput-boolean p4, p0, Laurabuyfix/PageReqCache$1;->val$flag:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Laurabuyfix/PageReqCache$1;->call()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/json/JSONObject;
    .registers 6

    .line 132
    # invokes: Laurabuyfix/PageReqCache;->origMethod()Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/PageReqCache;->access$000()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/PageReqCache$1;->val$repo:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/PageReqCache$1;->val$ep:Ljava/lang/String;

    iget-object v3, p0, Laurabuyfix/PageReqCache$1;->val$params:Ljava/util/Map;

    iget-boolean v4, p0, Laurabuyfix/PageReqCache$1;->val$flag:Z

    # invokes: Laurabuyfix/PageReqCache;->callOrig(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;
    invoke-static {v0, v1, v2, v3, v4}, Laurabuyfix/PageReqCache;->access$100(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
