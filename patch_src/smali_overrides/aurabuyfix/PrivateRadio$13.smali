.class Laurabuyfix/PrivateRadio$13;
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

    .line 521
    iput-object p1, p0, Laurabuyfix/PrivateRadio$13;->val$out:Ljava/util/List;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$13;->val$kw:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 522
    :try_start_0
    iget-object v0, p0, Laurabuyfix/PrivateRadio$13;->val$out:Ljava/util/List;

    iget-object v1, p0, Laurabuyfix/PrivateRadio$13;->val$kw:Ljava/lang/String;

    const/16 v2, 0x19

    # invokes: Laurabuyfix/PrivateRadio;->neteaseSearch(Ljava/lang/String;I)Ljava/util/List;
    invoke-static {v1, v2}, Laurabuyfix/PrivateRadio;->access$1800(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_d

    :catchall_d
    return-void
.end method
