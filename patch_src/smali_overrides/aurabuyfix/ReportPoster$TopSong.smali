.class final Laurabuyfix/ReportPoster$TopSong;
.super Ljava/lang/Object;
.source "ReportPoster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportPoster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TopSong"
.end annotation


# instance fields
.field artist:Ljava/lang/String;

.field artwork:Ljava/lang/String;

.field plays:I

.field seconds:I

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 190
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/ReportPoster$TopSong;->title:Ljava/lang/String;

    .line 191
    iput-object v0, p0, Laurabuyfix/ReportPoster$TopSong;->artist:Ljava/lang/String;

    .line 192
    iput-object v0, p0, Laurabuyfix/ReportPoster$TopSong;->artwork:Ljava/lang/String;

    .line 193
    const/4 v0, 0x0

    iput v0, p0, Laurabuyfix/ReportPoster$TopSong;->plays:I

    .line 194
    iput v0, p0, Laurabuyfix/ReportPoster$TopSong;->seconds:I

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/ReportPoster$1;)V
    .locals 0

    .line 189
    invoke-direct {p0}, Laurabuyfix/ReportPoster$TopSong;-><init>()V

    return-void
.end method
