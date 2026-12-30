.class final Laurabuyfix/MssSingBridge$2;
.super Ljava/lang/Object;
.source "MssSingBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MssSingBridge;->syncNativeState()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$e:F

.field final synthetic val$en:Z

.field final synthetic val$u:Ljava/lang/Object;


# direct methods
.method constructor <init>(ZLjava/lang/Object;F)V
    .locals 0

    .line 348
    iput-boolean p1, p0, Laurabuyfix/MssSingBridge$2;->val$en:Z

    iput-object p2, p0, Laurabuyfix/MssSingBridge$2;->val$u:Ljava/lang/Object;

    iput p3, p0, Laurabuyfix/MssSingBridge$2;->val$e:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 351
    :try_start_0
    invoke-static {v0}, Laurabuyfix/MssSingBridge;->access$602(Z)Z

    .line 352
    iget-boolean v2, p0, Laurabuyfix/MssSingBridge$2;->val$en:Z

    if-nez v2, :cond_0

    .line 353
    iget-object v2, p0, Laurabuyfix/MssSingBridge$2;->val$u:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "i"

    new-array v4, v0, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object p0, p0, Laurabuyfix/MssSingBridge$2;->val$u:Ljava/lang/Object;

    new-array v0, v0, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v3, v0, v1

    invoke-virtual {v2, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 355
    :cond_0
    iget-object v2, p0, Laurabuyfix/MssSingBridge$2;->val$u:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "j"

    new-array v4, v0, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Laurabuyfix/MssSingBridge$2;->val$u:Ljava/lang/Object;

    new-array v0, v0, [Ljava/lang/Object;

    iget p0, p0, Laurabuyfix/MssSingBridge$2;->val$e:F

    const v4, 0x3c23d70a    # 0.01f

    invoke-static {v4, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    aput-object p0, v0, v1

    invoke-virtual {v2, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 359
    :catchall_0
    :goto_0
    invoke-static {v1}, Laurabuyfix/MssSingBridge;->access$602(Z)Z

    return-void
.end method
