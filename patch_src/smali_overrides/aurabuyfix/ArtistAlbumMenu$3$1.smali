.class Laurabuyfix/ArtistAlbumMenu$3$1;
.super Ljava/lang/Object;
.source "ArtistAlbumMenu.java"

# interfaces
.implements Laurabuyfix/AuraPanelUi$ChoiceCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtistAlbumMenu$3;->render(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ArtistAlbumMenu$3;


# direct methods
.method constructor <init>(Laurabuyfix/ArtistAlbumMenu$3;)V
    .locals 0

    .line 69
    iput-object p1, p0, Laurabuyfix/ArtistAlbumMenu$3$1;->this$0:Laurabuyfix/ArtistAlbumMenu$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChoice(I)V
    .locals 0

    .line 72
    invoke-static {p1}, Laurabuyfix/ArtistAlbumFx;->setPhMode(I)V

    .line 73
    return-void
.end method
