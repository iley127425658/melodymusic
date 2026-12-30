.class final Laurabuyfix/ArtistAlbumMenu$3;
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

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Ljava/lang/Object;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 68
    invoke-static {}, Laurabuyfix/ArtistAlbumMenu;->access$100()[Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->getPhMode()I

    move-result v4

    new-instance v5, Laurabuyfix/ArtistAlbumMenu$3$1;

    invoke-direct {v5, p0}, Laurabuyfix/ArtistAlbumMenu$3$1;-><init>(Laurabuyfix/ArtistAlbumMenu$3;)V

    const v1, 0x51a3d301

    const-string v2, "\u5360\u4f4d\u6837\u5f0f"

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraPanelUi;->addChoice(Ljava/lang/Object;ILjava/lang/String;[Ljava/lang/String;ILaurabuyfix/AuraPanelUi$ChoiceCb;)V

    .line 75
    return-void
.end method
