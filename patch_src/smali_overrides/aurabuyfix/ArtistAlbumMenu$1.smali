.class final Laurabuyfix/ArtistAlbumMenu$1;
.super Ljava/lang/Object;
.source "ArtistAlbumMenu.java"

# interfaces
.implements Laurabuyfix/AuraPanelUi$RowContent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtistAlbumMenu;->ensureInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 46
    const v0, 0x51a3d101

    const-string v1, "\u7b80\u4ecb"

    const-string v2, "\u663e\u793a\u6b4c\u624b\u7b80\u4ecb\u4e0e\u8d44\u6599\u63cf\u8ff0"

    const-string v3, "artist_bio"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    const v0, 0x51a3d102

    const-string v1, "\u5730\u533a"

    const-string v2, "\u663e\u793a\u6b4c\u624b\u6240\u5c5e\u5730\u533a\uff08\u6709\u5730\u533a\u6570\u636e\u65f6\u663e\u793a\uff09"

    const-string v3, "artist_region"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    const v0, 0x51a3d103    # 8.7948288E10f

    const-string v1, "\u98ce\u683c"

    const-string v2, "\u4ece\u672c\u5730\u6b4c\u66f2\u6807\u7b7e\u8bfb\u53d6\u97f3\u4e50\u98ce\u683c\uff08\u6709\u6570\u636e\u65f6\u663e\u793a\uff09"

    const-string v3, "artist_genre"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const v0, 0x51a3d104

    const-string v1, "\u51fa\u9053\u5e74\u4efd"

    const-string v2, "\u663e\u793a\u51fa\u9053\u5e74\u4efd\u6216\u6700\u65e9\u4f5c\u54c1\u5e74\u4efd\uff08\u6709\u6570\u636e\u65f6\u663e\u793a\uff09"

    const-string v3, "artist_year"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    const v0, 0x51a3d105

    const-string v1, "\u4f5c\u54c1\u6570\u91cf"

    const-string v2, "\u663e\u793a\u6b4c\u66f2\u6570\u91cf\u4e0e\u4e13\u8f91\u6570\u91cf\u7edf\u8ba1"

    const-string v3, "artist_count"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    return-void
.end method
