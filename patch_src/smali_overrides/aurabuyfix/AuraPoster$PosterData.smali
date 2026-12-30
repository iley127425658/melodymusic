.class final Laurabuyfix/AuraPoster$PosterData;
.super Ljava/lang/Object;
.source "AuraPoster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AuraPoster;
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
            "Laurabuyfix/AuraPoster$TopArtist;",
            ">;"
        }
    .end annotation
.end field

.field topArtist:Laurabuyfix/AuraPoster$TopArtist;

.field topGenre:Ljava/lang/String;

.field topListTag:Ljava/lang/String;

.field topSong:Laurabuyfix/AuraPoster$TopSong;

.field totalPlays:I

.field totalSeconds:J

.field uniqueSongs:I

.field wordsCount:I


# direct methods
.method private constructor <init>()V
    .registers 5

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 310
    iput v0, p0, Laurabuyfix/AuraPoster$PosterData;->rangeMode:I

    .line 311
    const-string v1, "\u4eca\u5e74"

    iput-object v1, p0, Laurabuyfix/AuraPoster$PosterData;->rangeLabel:Ljava/lang/String;

    const/4 v1, 0x0

    .line 312
    iput v1, p0, Laurabuyfix/AuraPoster$PosterData;->totalPlays:I

    const-wide/16 v2, 0x0

    .line 313
    iput-wide v2, p0, Laurabuyfix/AuraPoster$PosterData;->totalSeconds:J

    .line 314
    iput v1, p0, Laurabuyfix/AuraPoster$PosterData;->uniqueSongs:I

    const/4 v2, -0x1

    .line 315
    iput v2, p0, Laurabuyfix/AuraPoster$PosterData;->peakSlot:I

    .line 316
    const-string v2, ""

    iput-object v2, p0, Laurabuyfix/AuraPoster$PosterData;->activeTime:Ljava/lang/String;

    .line 317
    iput-object v2, p0, Laurabuyfix/AuraPoster$PosterData;->topGenre:Ljava/lang/String;

    .line 318
    iput v1, p0, Laurabuyfix/AuraPoster$PosterData;->genreCount:I

    .line 319
    iput v1, p0, Laurabuyfix/AuraPoster$PosterData;->nonPopGenreCount:I

    .line 320
    iput v1, p0, Laurabuyfix/AuraPoster$PosterData;->wordsCount:I

    .line 323
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Laurabuyfix/AuraPoster$PosterData;->top3:Ljava/util/ArrayList;

    .line 333
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/AuraPoster$PosterData;->tags:[Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/AuraPoster$1;)V
    .registers 2

    .line 309
    invoke-direct {p0}, Laurabuyfix/AuraPoster$PosterData;-><init>()V

    return-void
.end method
