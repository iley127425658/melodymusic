.class Laurabuyfix/PrivateRadio$15;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->fallbackSearchPool(Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$kw:Ljava/lang/String;

.field final synthetic val$out:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 527
    iput-object p1, p0, Laurabuyfix/PrivateRadio$15;->val$out:Ljava/util/List;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$15;->val$kw:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 528
    :try_start_0
    iget-object v0, p0, Laurabuyfix/PrivateRadio$15;->val$out:Ljava/util/List;

    iget-object v1, p0, Laurabuyfix/PrivateRadio$15;->val$kw:Ljava/lang/String;

    const/4 v2, 0x1

    const/16 v3, 0x19

    # invokes: Laurabuyfix/PrivateRadio;->kugouSearch(Ljava/lang/String;II)Ljava/util/List;
    invoke-static {v1, v2, v3}, Laurabuyfix/PrivateRadio;->access$2300(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_e

    :catchall_e
    return-void
.end method
