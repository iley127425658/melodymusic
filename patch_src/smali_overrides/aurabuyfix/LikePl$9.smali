.class final Laurabuyfix/LikePl$9;
.super Ljava/lang/Object;
.source "LikePl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePl;->fetchFullLikedPlaylist(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$mM:Ljava/lang/reflect/Method;

.field final synthetic val$pM:Ljava/lang/reflect/Method;

.field final synthetic val$xw0:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;)V
    .locals 0

    .line 786
    iput-object p1, p0, Laurabuyfix/LikePl$9;->val$mM:Ljava/lang/reflect/Method;

    iput-object p2, p0, Laurabuyfix/LikePl$9;->val$xw0:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/LikePl$9;->val$pM:Ljava/lang/reflect/Method;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 787
    :try_start_0
    iget-object v0, p0, Laurabuyfix/LikePl$9;->val$mM:Ljava/lang/reflect/Method;

    iget-object v1, p0, Laurabuyfix/LikePl$9;->val$xw0:Ljava/lang/Object;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Laurabuyfix/LikePl$9;->val$pM:Ljava/lang/reflect/Method;

    iget-object p0, p0, Laurabuyfix/LikePl$9;->val$xw0:Ljava/lang/Object;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
