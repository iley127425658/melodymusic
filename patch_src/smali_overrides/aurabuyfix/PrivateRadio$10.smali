.class Laurabuyfix/PrivateRadio$10;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->gatherPool(Laurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$all:Ljava/util/List;

.field final synthetic val$seed:Laurabuyfix/PrivateRadio$SongRef;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 478
    iput-object p1, p0, Laurabuyfix/PrivateRadio$10;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$10;->val$all:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 480
    :try_start_0
    iget-object v0, p0, Laurabuyfix/PrivateRadio$10;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    const/16 v1, 0x19

    # invokes: Laurabuyfix/PrivateRadio;->neteaseSimilarForSeed(Laurabuyfix/PrivateRadio$SongRef;I)Ljava/util/List;
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->access$1600(Laurabuyfix/PrivateRadio$SongRef;I)Ljava/util/List;

    move-result-object v0

    .line 481
    iget-object v1, p0, Laurabuyfix/PrivateRadio$10;->val$all:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 482
    iget-object v0, p0, Laurabuyfix/PrivateRadio$10;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    iget-object v0, v0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    const/16 v1, 0xf

    # invokes: Laurabuyfix/PrivateRadio;->na2(Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->access$1700(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    # invokes: Laurabuyfix/PrivateRadio;->neteaseSearch(Ljava/lang/String;I)Ljava/util/List;
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->access$1800(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 483
    iget-object v1, p0, Laurabuyfix/PrivateRadio$10;->val$all:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_20

    :catchall_20
    return-void
.end method
