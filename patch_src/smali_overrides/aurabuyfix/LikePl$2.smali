.class final Laurabuyfix/LikePl$2;
.super Ljava/lang/Object;
.source "LikePl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$msg:Ljava/lang/String;

.field final synthetic val$showToast:Z

.field final synthetic val$snap:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;ZLjava/lang/String;)V
    .locals 0

    .line 198
    iput-object p1, p0, Laurabuyfix/LikePl$2;->val$snap:Ljava/util/List;

    iput-boolean p2, p0, Laurabuyfix/LikePl$2;->val$showToast:Z

    iput-object p3, p0, Laurabuyfix/LikePl$2;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 200
    iget-object v0, p0, Laurabuyfix/LikePl$2;->val$snap:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    :try_start_0
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 201
    :cond_0
    iget-boolean v0, p0, Laurabuyfix/LikePl$2;->val$showToast:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Laurabuyfix/LikePl$2;->val$msg:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 202
    :try_start_1
    invoke-static {}, Laurabuyfix/LikePl;->access$000()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Laurabuyfix/LikePl$2;->val$msg:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    return-void
.end method
