.class final Laurabuyfix/ArtistAlbumFx$4;
.super Ljava/lang/Object;
.source "ArtistAlbumFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtistAlbumFx;->genreOf(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$pathsFinal:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 700
    iput-object p1, p0, Laurabuyfix/ArtistAlbumFx$4;->val$pathsFinal:Ljava/util/List;

    iput-object p2, p0, Laurabuyfix/ArtistAlbumFx$4;->val$cacheKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 703
    nop

    .line 705
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ArtistAlbumFx$4;->val$pathsFinal:Ljava/util/List;

    invoke-static {v0}, Laurabuyfix/ArtistAlbumFx;->access$500(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 707
    goto :goto_0

    .line 706
    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    .line 708
    :goto_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$600()Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/ArtistAlbumFx$4;->val$cacheKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    const-string v0, "#NONE#"

    :cond_1
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$700()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/ArtistAlbumFx$4;->val$cacheKey:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 711
    :try_start_1
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$800()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 712
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$800()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 713
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 714
    :goto_1
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$800()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1, v0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 717
    :cond_3
    goto :goto_2

    .line 716
    :catchall_1
    move-exception v0

    .line 718
    :goto_2
    return-void
.end method
