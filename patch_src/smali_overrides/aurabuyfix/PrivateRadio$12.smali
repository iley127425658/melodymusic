.class Laurabuyfix/PrivateRadio$12;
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
.method constructor <init>(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 496
    iput-object p1, p0, Laurabuyfix/PrivateRadio$12;->val$all:Ljava/util/List;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$12;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 498
    :try_start_0
    iget-object v0, p0, Laurabuyfix/PrivateRadio$12;->val$all:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Laurabuyfix/PrivateRadio$12;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    # invokes: Laurabuyfix/PrivateRadio;->safeQ(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;
    invoke-static {v2}, Laurabuyfix/PrivateRadio;->access$2000(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Laurabuyfix/PrivateRadio$12;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    # invokes: Laurabuyfix/PrivateRadio;->safeA(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;
    invoke-static {v2}, Laurabuyfix/PrivateRadio;->access$2100(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x19

    const/4 v3, 0x1

    # invokes: Laurabuyfix/PrivateRadio;->kugouSearch(Ljava/lang/String;II)Ljava/util/List;
    invoke-static {v1, v3, v2}, Laurabuyfix/PrivateRadio;->access$2300(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 499
    iget-object v0, p0, Laurabuyfix/PrivateRadio$12;->val$all:Ljava/util/List;

    iget-object v1, p0, Laurabuyfix/PrivateRadio$12;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    iget-object v1, v1, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    const/16 v2, 0xf

    # invokes: Laurabuyfix/PrivateRadio;->kugouSearch(Ljava/lang/String;II)Ljava/util/List;
    invoke-static {v1, v3, v2}, Laurabuyfix/PrivateRadio;->access$2300(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 500
    iget-object v0, p0, Laurabuyfix/PrivateRadio$12;->val$all:Ljava/util/List;

    # invokes: Laurabuyfix/PrivateRadio;->kugouRecommendOnce()Ljava/util/List;
    invoke-static {}, Laurabuyfix/PrivateRadio;->access$2400()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_44
    .catchall {:try_start_0 .. :try_end_44} :catchall_44

    :catchall_44
    return-void
.end method
