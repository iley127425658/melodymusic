.class final Laurabuyfix/ReportPoster$TopArtist;
.super Ljava/lang/Object;
.source "ReportPoster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportPoster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TopArtist"
.end annotation


# instance fields
.field avatarUrl:Ljava/lang/String;

.field mid:Ljava/lang/String;

.field name:Ljava/lang/String;

.field plays:I

.field seconds:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 198
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/ReportPoster$TopArtist;->name:Ljava/lang/String;

    .line 199
    iput-object v0, p0, Laurabuyfix/ReportPoster$TopArtist;->avatarUrl:Ljava/lang/String;

    .line 200
    iput-object v0, p0, Laurabuyfix/ReportPoster$TopArtist;->mid:Ljava/lang/String;

    .line 201
    const/4 v0, 0x0

    iput v0, p0, Laurabuyfix/ReportPoster$TopArtist;->plays:I

    .line 202
    iput v0, p0, Laurabuyfix/ReportPoster$TopArtist;->seconds:I

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/ReportPoster$1;)V
    .locals 0

    .line 197
    invoke-direct {p0}, Laurabuyfix/ReportPoster$TopArtist;-><init>()V

    return-void
.end method
