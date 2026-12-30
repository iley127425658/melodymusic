.class final Laurabuyfix/ArtistAlbumMenu$2;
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

    .line 54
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

    .line 57
    const v0, 0x51a3d201

    const-string v1, "\u53d1\u884c\u65e5\u671f"

    const-string v2, "\u663e\u793a\u4e13\u8f91\u53d1\u884c\u65f6\u95f4 / \u65e5\u671f\u4fe1\u606f"

    const-string v3, "album_date"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const v0, 0x51a3d202

    const-string v1, "\u66f2\u98ce"

    const-string v2, "\u4ece\u672c\u5730\u6b4c\u66f2\u6807\u7b7e\u8bfb\u53d6\u66f2\u98ce\uff08\u6709\u6807\u7b7e\u65f6\u663e\u793a\uff09"

    const-string v3, "album_genre"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const v0, 0x51a3d203

    const-string v1, "\u65f6\u957f"

    const-string v2, "\u663e\u793a\u4e13\u8f91\u6b4c\u66f2\u603b\u65f6\u957f"

    const-string v3, "album_duration"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const v0, 0x51a3d204

    const-string v1, "\u5531\u7247\u516c\u53f8"

    const-string v2, "\u663e\u793a\u53d1\u884c\u516c\u53f8 / \u5531\u7247\u516c\u53f8"

    const-string v3, "album_label"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const v0, 0x51a3d205

    const-string v1, "\u7248\u6743\u4fe1\u606f"

    const-string v2, "\u663e\u793a\u4e13\u8f91\u7248\u6743\u8bf4\u660e\u6587\u5b57"

    const-string v3, "album_copy"

    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/ArtistAlbumMenu;->access$000(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    return-void
.end method
