.class final Laurabuyfix/LikePl$8;
.super Ljava/lang/Object;
.source "LikePl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePl;->callJ2Load(Ljava/lang/Object;Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Ljava/lang/Object;

.field final synthetic val$j2:Ljava/lang/reflect/Method;

.field final synthetic val$rM:Ljava/lang/reflect/Method;

.field final synthetic val$v50:Ljava/lang/Object;

.field final synthetic val$visibleIdx:I

.field final synthetic val$xw0:Ljava/lang/Object;


# direct methods
.method constructor <init>(ILjava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 739
    iput p1, p0, Laurabuyfix/LikePl$8;->val$visibleIdx:I

    iput-object p2, p0, Laurabuyfix/LikePl$8;->val$rM:Ljava/lang/reflect/Method;

    iput-object p3, p0, Laurabuyfix/LikePl$8;->val$xw0:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/LikePl$8;->val$j2:Ljava/lang/reflect/Method;

    iput-object p5, p0, Laurabuyfix/LikePl$8;->val$v50:Ljava/lang/Object;

    iput-object p6, p0, Laurabuyfix/LikePl$8;->val$cb:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 742
    :try_start_0
    iget v0, p0, Laurabuyfix/LikePl$8;->val$visibleIdx:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    iget-object v3, p0, Laurabuyfix/LikePl$8;->val$rM:Ljava/lang/reflect/Method;

    iget-object v4, p0, Laurabuyfix/LikePl$8;->val$xw0:Ljava/lang/Object;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 744
    :cond_0
    iget-object v0, p0, Laurabuyfix/LikePl$8;->val$j2:Ljava/lang/reflect/Method;

    iget-object v3, p0, Laurabuyfix/LikePl$8;->val$v50:Ljava/lang/Object;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Laurabuyfix/LikePl$8;->val$xw0:Ljava/lang/Object;

    aput-object v5, v4, v1

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v1, v4, v2

    iget-object p0, p0, Laurabuyfix/LikePl$8;->val$cb:Ljava/lang/Object;

    const/4 v1, 0x2

    aput-object p0, v4, v1

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x3

    aput-object p0, v4, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 746
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "J2 invoke err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraLikePl"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
