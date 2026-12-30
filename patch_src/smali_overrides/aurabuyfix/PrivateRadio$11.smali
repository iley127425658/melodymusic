.class Laurabuyfix/PrivateRadio$11;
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

    .line 486
    iput-object p1, p0, Laurabuyfix/PrivateRadio$11;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$11;->val$all:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 488
    :try_start_0
    iget-object v0, p0, Laurabuyfix/PrivateRadio$11;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    const/4 v1, 0x1

    # invokes: Laurabuyfix/PrivateRadio;->qqRadar(ILaurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    invoke-static {v1, v0}, Laurabuyfix/PrivateRadio;->access$1900(ILaurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v0

    .line 489
    iget-object v2, p0, Laurabuyfix/PrivateRadio$11;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    const/4 v3, 0x2

    # invokes: Laurabuyfix/PrivateRadio;->qqRadar(ILaurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    invoke-static {v3, v2}, Laurabuyfix/PrivateRadio;->access$1900(ILaurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v2

    .line 490
    iget-object v3, p0, Laurabuyfix/PrivateRadio$11;->val$all:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 491
    iget-object v0, p0, Laurabuyfix/PrivateRadio$11;->val$all:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 492
    iget-object v0, p0, Laurabuyfix/PrivateRadio$11;->val$all:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Laurabuyfix/PrivateRadio$11;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    # invokes: Laurabuyfix/PrivateRadio;->safeQ(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;
    invoke-static {v3}, Laurabuyfix/PrivateRadio;->access$2000(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Laurabuyfix/PrivateRadio$11;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    # invokes: Laurabuyfix/PrivateRadio;->safeA(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;
    invoke-static {v3}, Laurabuyfix/PrivateRadio;->access$2100(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xf

    # invokes: Laurabuyfix/PrivateRadio;->qqSearch(Ljava/lang/String;II)Ljava/util/List;
    invoke-static {v2, v1, v3}, Laurabuyfix/PrivateRadio;->access$2200(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 493
    iget-object v0, p0, Laurabuyfix/PrivateRadio$11;->val$all:Ljava/util/List;

    iget-object v2, p0, Laurabuyfix/PrivateRadio$11;->val$seed:Laurabuyfix/PrivateRadio$SongRef;

    iget-object v2, v2, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    # invokes: Laurabuyfix/PrivateRadio;->qqSearch(Ljava/lang/String;II)Ljava/util/List;
    invoke-static {v2, v1, v3}, Laurabuyfix/PrivateRadio;->access$2200(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_50
    .catchall {:try_start_0 .. :try_end_50} :catchall_50

    :catchall_50
    return-void
.end method
