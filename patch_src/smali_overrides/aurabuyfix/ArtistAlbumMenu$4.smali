.class final Laurabuyfix/ArtistAlbumMenu$4;
.super Ljava/lang/Object;
.source "ArtistAlbumMenu.java"

# interfaces
.implements Laurabuyfix/AuraPanelUi$SwitchCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtistAlbumMenu;->addPrefSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 81
    iput-object p1, p0, Laurabuyfix/ArtistAlbumMenu$4;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    .line 84
    iget-object v0, p0, Laurabuyfix/ArtistAlbumMenu$4;->val$key:Ljava/lang/String;

    invoke-static {v0, p1}, Laurabuyfix/ArtistAlbumFx;->setPref(Ljava/lang/String;Z)V

    .line 85
    return-void
.end method
