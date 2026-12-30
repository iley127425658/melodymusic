.class public final Laurabuyfix/TagHub$MatchInfo;
.super Ljava/lang/Object;
.source "TagHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/TagHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MatchInfo"
.end annotation


# instance fields
.field public album:Ljava/lang/String;

.field public albumArtist:Ljava/lang/String;

.field public artist:Ljava/lang/String;

.field public composer:Ljava/lang/String;

.field public coverUrl:Ljava/lang/String;

.field public durationMs:J

.field public lyricist:Ljava/lang/String;

.field public releaseDate:Ljava/lang/String;

.field public score:I

.field public source:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public track:Ljava/lang/String;

.field public year:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->source:Ljava/lang/String;

    .line 53
    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->title:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->artist:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->album:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->composer:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->lyricist:Ljava/lang/String;

    .line 54
    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->year:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->track:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->albumArtist:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->releaseDate:Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/TagHub$MatchInfo;->coverUrl:Ljava/lang/String;

    return-void
.end method
