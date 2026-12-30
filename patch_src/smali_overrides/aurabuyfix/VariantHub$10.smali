.class Laurabuyfix/VariantHub$10;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub;->searchAll(Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$out:Ljava/util/List;

.field final synthetic val$q:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 646
    iput-object p1, p0, Laurabuyfix/VariantHub$10;->val$q:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/VariantHub$10;->val$out:Ljava/util/List;

    iput-object p3, p0, Laurabuyfix/VariantHub$10;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 647
    :try_start_0
    iget-object v0, p0, Laurabuyfix/VariantHub$10;->val$q:Ljava/lang/String;

    iget-object v1, p0, Laurabuyfix/VariantHub$10;->val$out:Ljava/util/List;

    # invokes: Laurabuyfix/VariantHub;->searchKugou(Ljava/lang/String;Ljava/util/List;)V
    invoke-static {v0, v1}, Laurabuyfix/VariantHub;->access$1100(Ljava/lang/String;Ljava/util/List;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    :catchall_7
    iget-object v0, p0, Laurabuyfix/VariantHub$10;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
