.class public final Laurabuyfix/ReportData$Stats;
.super Ljava/lang/Object;
.source "ReportData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Stats"
.end annotation


# instance fields
.field public artists:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Laurabuyfix/ReportData$ArtistAgg;",
            ">;"
        }
    .end annotation
.end field

.field public genreLoading:Z

.field public genrePct:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public genres:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public lyricLoading:Z

.field public peakSlot:I

.field public rangeMode:I

.field public rangeStartMs:J

.field public slotCounts:[J

.field public topGenreLabel:Ljava/lang/String;

.field public topSongs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Laurabuyfix/ReportData$SongAgg;",
            ">;"
        }
    .end annotation
.end field

.field public totalPlays:I

.field public totalSeconds:J

.field public uniqueSongs:I

.field public words:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Laurabuyfix/ReportData$WordItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    new-array v0, v0, [J

    .line 73
    iput-object v0, p0, Laurabuyfix/ReportData$Stats;->slotCounts:[J

    const/4 v0, -0x1

    .line 74
    iput v0, p0, Laurabuyfix/ReportData$Stats;->peakSlot:I

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laurabuyfix/ReportData$Stats;->artists:Ljava/util/ArrayList;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laurabuyfix/ReportData$Stats;->topSongs:Ljava/util/ArrayList;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laurabuyfix/ReportData$Stats;->words:Ljava/util/ArrayList;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laurabuyfix/ReportData$Stats;->genres:Ljava/util/ArrayList;

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laurabuyfix/ReportData$Stats;->genrePct:Ljava/util/ArrayList;

    const-string v0, ""

    .line 81
    iput-object v0, p0, Laurabuyfix/ReportData$Stats;->topGenreLabel:Ljava/lang/String;

    return-void
.end method
