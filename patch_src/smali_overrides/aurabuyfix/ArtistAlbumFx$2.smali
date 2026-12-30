.class final Laurabuyfix/ArtistAlbumFx$2;
.super Ljava/lang/Object;
.source "ArtistAlbumFx.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtistAlbumFx;->drawStatRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$comp:Ljava/lang/Object;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 484
    iput-object p1, p0, Laurabuyfix/ArtistAlbumFx$2;->val$comp:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/ArtistAlbumFx$2;->val$label:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/ArtistAlbumFx$2;->val$value:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 488
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$000()V

    .line 489
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$100()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$200()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$300()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$400()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 490
    :cond_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$300()Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$400()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 491
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$200()Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v6, v1, [Ljava/lang/Object;

    iget-object v7, p0, Laurabuyfix/ArtistAlbumFx$2;->val$comp:Ljava/lang/Object;

    aput-object v7, v6, v4

    aput-object v0, v6, v5

    invoke-virtual {v2, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 492
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->access$100()Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v6, p0, Laurabuyfix/ArtistAlbumFx$2;->val$label:Ljava/lang/String;

    aput-object v6, v2, v4

    iget-object v6, p0, Laurabuyfix/ArtistAlbumFx$2;->val$value:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v5

    aput-object v3, v2, v1

    const/4 v1, 0x3

    iget-object v5, p0, Laurabuyfix/ArtistAlbumFx$2;->val$comp:Ljava/lang/Object;

    aput-object v5, v2, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v2, v4

    const/4 v1, 0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v1

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 495
    goto :goto_1

    .line 489
    :cond_1
    :goto_0
    return-void

    .line 493
    :catchall_0
    move-exception v0

    .line 494
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stat row draw skipped: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/ArtistAlbumFx$2;->val$label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AuraArtistAlbumFx"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 496
    :goto_1
    return-void
.end method
