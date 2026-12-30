.class Laurabuyfix/PrivateRadio$9;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->buildBatch(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/List<",
        "Laurabuyfix/PrivateRadio$SongRef;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic val$rs:Laurabuyfix/PrivateRadio$SongRef;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadio$SongRef;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 437
    iput-object p1, p0, Laurabuyfix/PrivateRadio$9;->val$rs:Laurabuyfix/PrivateRadio$SongRef;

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

    .line 437
    invoke-virtual {p0}, Laurabuyfix/PrivateRadio$9;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 438
    iget-object v0, p0, Laurabuyfix/PrivateRadio$9;->val$rs:Laurabuyfix/PrivateRadio$SongRef;

    const/4 v1, 0x0

    # invokes: Laurabuyfix/PrivateRadio;->gatherPool(Laurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->access$1500(Laurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
