.class final Laurabuyfix/ReportPoster$PosterData;
.super Ljava/lang/Object;
.source "ReportPoster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportPoster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PosterData"
.end annotation


# instance fields
.field activeTime:Ljava/lang/String;

.field bigText:Ljava/lang/String;

.field dateRight:Ljava/lang/String;

.field eyebrow:Ljava/lang/String;

.field genreCount:I

.field nonPopGenreCount:I

.field peakSlot:I

.field personaCode:Ljava/lang/String;

.field personaDesc:Ljava/lang/String;

.field personaTitle:Ljava/lang/String;

.field pillText:Ljava/lang/String;

.field rangeLabel:Ljava/lang/String;

.field rangeMode:I

.field subTitle:Ljava/lang/String;

.field tags:[Ljava/lang/String;

.field top3:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Laurabuyfix/ReportPoster$TopArtist;",
            ">;"
        }
    .end annotation
.end field

.field topArtist:Laurabuyfix/ReportPoster$TopArtist;

.field topGenre:Ljava/lang/String;

.field topListTag:Ljava/lang/String;

.field topSong:Laurabuyfix/ReportPoster$TopSong;

.field totalPlays:I

.field totalSeconds:J

.field uniqueSongs:I

.field wordsCount:I


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 206
    const/4 v0, 0x3

    iput v0, p0, Laurabuyfix/ReportPoster$PosterData;->rangeMode:I

    .line 207
    const-string v1, "\u4eca\u5e74"

    iput-object v1, p0, Laurabuyfix/ReportPoster$PosterData;->rangeLabel:Ljava/lang/String;

    .line 208
    const/4 v1, 0x0

    iput v1, p0, Laurabuyfix/ReportPoster$PosterData;->totalPlays:I

    .line 209
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Laurabuyfix/ReportPoster$PosterData;->totalSeconds:J

    .line 210
    iput v1, p0, Laurabuyfix/ReportPoster$PosterData;->uniqueSongs:I

    .line 211
    const/4 v2, -0x1

    iput v2, p0, Laurabuyfix/ReportPoster$PosterData;->peakSlot:I

    .line 212
    const-string v2, ""

    iput-object v2, p0, Laurabuyfix/ReportPoster$PosterData;->activeTime:Ljava/lang/String;

    .line 213
    iput-object v2, p0, Laurabuyfix/ReportPoster$PosterData;->topGenre:Ljava/lang/String;

    .line 214
    iput v1, p0, Laurabuyfix/ReportPoster$PosterData;->genreCount:I

    .line 215
    iput v1, p0, Laurabuyfix/ReportPoster$PosterData;->nonPopGenreCount:I

    .line 216
    iput v1, p0, Laurabuyfix/ReportPoster$PosterData;->wordsCount:I

    .line 219
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Laurabuyfix/ReportPoster$PosterData;->top3:Ljava/util/ArrayList;

    .line 229
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/ReportPoster$PosterData;->tags:[Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/ReportPoster$1;)V
    .locals 0

    .line 205
    invoke-direct {p0}, Laurabuyfix/ReportPoster$PosterData;-><init>()V

    return-void
.end method
