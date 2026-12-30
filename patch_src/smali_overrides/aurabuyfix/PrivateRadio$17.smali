.class Laurabuyfix/PrivateRadio$17;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->callSuspendBlocking(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;J)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$m:Ljava/lang/reflect/Method;

.field final synthetic val$plainArgs:[Ljava/lang/Object;

.field final synthetic val$receiver:Ljava/lang/Object;


# direct methods
.method constructor <init>([Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 946
    iput-object p1, p0, Laurabuyfix/PrivateRadio$17;->val$plainArgs:[Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$17;->val$m:Ljava/lang/reflect/Method;

    iput-object p3, p0, Laurabuyfix/PrivateRadio$17;->val$receiver:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 948
    new-instance v0, Laurabuyfix/PrivateRadio$17$1;

    invoke-direct {v0, p0}, Laurabuyfix/PrivateRadio$17$1;-><init>(Laurabuyfix/PrivateRadio$17;)V

    .line 968
    const-class v1, Laurabuyfix/PrivateRadio;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    # getter for: Laurabuyfix/PrivateRadio;->sBd2Class:Ljava/lang/Class;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$2700()Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {v1, v2, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    .line 970
    :try_start_17
    # getter for: Laurabuyfix/PrivateRadio;->sLeO0:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$2900()Ljava/lang/reflect/Method;

    move-result-object v1

    # getter for: Laurabuyfix/PrivateRadio;->sEmptyCtx:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$2800()Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_28
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_17 .. :try_end_28} :catch_29

    return-object v0

    :catch_29
    move-exception v0

    .line 972
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    .line 973
    instance-of v1, v0, Ljava/lang/Exception;

    if-nez v1, :cond_3f

    .line 974
    instance-of v1, v0, Ljava/lang/Error;

    if-eqz v1, :cond_39

    check-cast v0, Ljava/lang/Error;

    throw v0

    .line 975
    :cond_39
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 973
    :cond_3f
    check-cast v0, Ljava/lang/Exception;

    throw v0
.end method
